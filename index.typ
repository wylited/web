#import "lib.typ": page, serve

#serve(("favicon.ico", "styles.css", "colors.css", "typography.css", "fonts.css"))
#include "illustrations.typ"
#include "prose.typ"
#include "reports.typ"

#page("index.html", title: [Home], lbl: "index")[
= Hey, I'm wylited

That's a psuedonym, you probably don't know me. Notably I'm

- An #link("https://en.wikipedia.org/wiki/Capture_the_flag_(cybersecurity)")[CTF] player for HKUST Team #link("https://ctftime.org/team/65249")[Firebird]
- Studying a Bachelors in Computer Engineering #sym.at #link("https://hkust.edu.hk/")[HKUST] '29
- Your local #link("https://rust-lang.org")[rust-lang] and #link("https://typst.app/")[typst] addict as well as a #link("https://nixos.org")[nix] and #link("https://github.com/doomemacs/doomemacs")[doom] #link("https://www.gnu.org/s/emacs/")[emacs] user

Currently Reading: The King in Yellow - Robert W. Chambers

A note that this website is completely generated in typst, and is experimental, so bear with me.

== Explore other pages

A series of some #link(<Reports>)[technical reports and writeups], on a breadth of academic topics. \
If non-fiction is more of your style, a collection of #link(<Prose>)[prose]. \
Or perhaps you don't like reading at all, in that case I have some #link(<Illustrations>)[illustrations]. \
]
