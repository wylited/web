#!/bin/bash
# Post-process Typst-generated HTML files:
# 1. Fix cross-references (.html -> /)
# 2. Move <link> and <meta> elements from <body> into <head>

python3 - <<'PYEOF'
import re, glob, os

for path in glob.glob('dist/*.html') + glob.glob('dist/*/*.html'):
    with open(path) as f:
        html = f.read()

    # 1. Fix cross-references
    html = re.sub(r'href="([^"#:]+)\.html"', r'href="\1/"', html)

    # 2. Extract <link> and <meta> elements from <body>
    #    These are injected by Typst's html.elem() but belong in <head>
    body_pattern = re.compile(
        r'^(\s*)<(link|meta)\s[^>]*?(?:/>|>)\s*$', re.MULTILINE
    )
    
    elements_to_move = []
    for m in body_pattern.finditer(html):
        before_head = html[:m.start()].count('</head>') > 0
        line = m.group(0).strip()
        # Only move elements that are NOT already inside <head>
        # Check: is this element after <body>?
        body_start = html.find('<body>')
        if body_start >= 0 and m.start() > body_start:
            elements_to_move.append(line)

    # Remove duplicates
    elements_to_move = list(dict.fromkeys(elements_to_move))

    # Filter: only move link/meta that aren't charset/viewport (those are already in head)
    elements_to_move = [e for e in elements_to_move 
                        if not ('charset=' in e and 'utf-8' in e) 
                        and not ('viewport' in e)]

    if elements_to_move:
        # Remove these elements from their current position (in body)
        for elem in elements_to_move:
            # Match the element as a standalone line with optional whitespace
            escaped = re.escape(elem)
            html = re.sub(r'^\s*' + escaped + r'\s*$', '', html, flags=re.MULTILINE)

        # Insert before </head>
        insert_block = '\n    '.join(elements_to_move)
        html = html.replace('</head>', f'\n    {insert_block}\n  </head>')

    with open(path, 'w') as f:
        f.write(html)

    print(f"  Processed: {path}")

print("Done!")
PYEOF