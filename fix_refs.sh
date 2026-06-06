#!/bin/bash
# Post-process Typst-generated HTML files:
# 1. Fix cross-references (.html -> /)
# 2. Move <link> and <meta> elements from <body> into <head>

set -e

for file in dist/*.html dist/*/*.html; do
  if [ ! -f "$file" ]; then
    continue
  fi

  # 1. Fix cross-references: .html -> /
  sed -i 's/href="\([^"#:]*\)\.html"/href="\1\/"/g' "$file"

  # 2. Move <link> and <meta> from <body> to <head>
  #    Typst injects these via html.elem() into <body>, but they belong in <head>.
  #    Strategy: split file into head/body, extract tags from body, move to head.

  body_line=$(grep -n '<body>' "$file" | head -1 | cut -d: -f1)

  if [ -z "$body_line" ]; then
    continue
  fi

  # Get the body portion (from <body> to end)
  body_content=$(sed -n "$((body_line)),\$p" "$file")

  # Extract <link>/<meta> lines from body content (skip charset/viewport)
  tags_to_move=$(printf '%s\n' "$body_content" | \
    grep -E '^\s*<(link|meta) ' | \
    grep -v 'charset=' | \
    grep -v 'viewport=' | \
    sed 's/^[[:space:]]*//;s/[[:space:]]*$//' | \
    awk '!seen[$0]++')

  if [ -z "$tags_to_move" ]; then
    continue
  fi

  # Build the new file:
  # - Lines 1 to (body_line - 1): head section (unchanged, minus </head>)
  # - Insert the extracted tags before </head>
  # - Body section with the extracted tags removed

  head_close_line=$(grep -n '</head>' "$file" | head -1 | cut -d: -f1)

  # Remove the tag lines from the FULL file (they only exist in body, so this is safe
  # since we haven't inserted them into head yet)
  # But we must only remove them AFTER the <body> line
  tmp=$(mktemp)
  
  # Write lines before </head>
  sed -n "1,$((head_close_line - 1))p" "$file" > "$tmp"
  
  # Add the tags
  while IFS= read -r tag; do
    [ -z "$tag" ] && continue
    echo "    ${tag}" >> "$tmp"
  done <<< "$tags_to_move"
  
  # Write </head> to <body> line
  sed -n "${head_close_line},${body_line}p" "$file" >> "$tmp"
  
  # Write the body content, skipping lines that match our tags
  after_body_line=$((body_line + 1))
  total_lines=$(wc -l < "$file")
  
  # For each line in the body, check if it's one of the tags to remove
  # We use a temp file with the tags as patterns
  tag_patterns=$(mktemp)
  while IFS= read -r tag; do
    [ -z "$tag" ] && continue
    # Escape for fixed-string matching
    printf '%s\n' "$tag" >> "$tag_patterns"
  done <<< "$tags_to_move"
  
  # Process body lines: skip if they match a tag (after trimming whitespace)
  sed -n "$((body_line + 1)),\$p" "$file" | while IFS= read -r line; do
    trimmed=$(echo "$line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
    skip=0
    while IFS= read -r pattern; do
      [ -z "$pattern" ] && continue
      if [ "$trimmed" = "$pattern" ]; then
        skip=1
        break
      fi
    done < "$tag_patterns"
    if [ "$skip" -eq 0 ]; then
      printf '%s\n' "$line"
    fi
  done >> "$tmp"
  
  rm -f "$tag_patterns"
  mv "$tmp" "$file"

done