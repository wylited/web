#import "lib.typ": page, serve

#serve(("favicon.ico", "styles.css", "colors.css", "typography.css", "fonts.css"))
#include "illustrations.typ"
#include "prose.typ"
#include "reports.typ"
#include "meta.typ"

#page("index.html", title: [Home], lbl: "index")[
= Hey, I'm wylited

That's a psuedonym, you probably don't know me. Notably I'm

- An #link("https://en.wikipedia.org/wiki/Capture_the_flag_(cybersecurity)")[CTF] player for HKUST Team #link("https://ctftime.org/team/65249")[Firebird]
- Studying a Bachelors in Computer Engineering #sym.at #link("https://hkust.edu.hk/")[HKUST] '29
- Your local #link("https://rust-lang.org")[rust-lang] and #link("https://typst.app/")[typst] addict as well as a #link("https://nixos.org")[nix] and #link("https://github.com/doomemacs/doomemacs")[doom] #link("https://www.gnu.org/s/emacs/")[emacs] user

Currently Reading: #link("https://en.wikipedia.org/wiki/The_King_in_Yellow")[The King in Yellow] - #link("https://en.wikipedia.org/wiki/Robert_W._Chambers")[Robert W. Chambers]

== Explore other pages

If you are someone who is curious on how this website was made, read the  #link(<Meta>)[meta] page! \
A series of some #link(<Reports>)[technical reports and writeups], on a breadth of academic topics. \
If non-fiction is more of your style, a collection of #link(<Prose>)[prose]. \
Or perhaps you don't like reading at all, in that case I have some #link(<Illustrations>)[illustrations].

== Other websites

I hope to refer some more websites I enjoy in the future, but for now:

If you are someone who is curious on how other websites are made, you can visit them on the #link("https://meta-ring.hedy.dev/")[meta-ring]! Here are the #link("https://meta-ring.hedy.dev/previous")[previous] and #link("https://meta-ring.hedy.dev/next")[next] website.
]
