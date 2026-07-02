#import "lib.typ": page
#include "reports/secure-communication-advanced.typ"
#include "reports/cioccolato.typ"
#include "reports/fractional-rsa.typ"
#include "reports/fire-drop.typ"
#include "reports/oneclick.typ"

// TODO! Find a nicer way to do this

#asset(
  "Reports/mathia.pdf",
  read("reports/mathia.pdf", encoding: none),
) <mathia>

#asset(
  "Reports/mathee.pdf",
  read("reports/mathee.pdf", encoding: none),
) <mathee>

#page("Reports/index.html", title: [Reports], lbl: "Reports")[

= Technical Reports and Writeups
A brief collation of my research and investigations from topics relating to CTF (Competitive Cybersecurity), academia, and projects. In no particular order.

- #link(<Secure-Communication-Advanced>)[Secure Communication (Advanced)], a writeup for a pwn (Binary Exploitation) challenge in PolyUCTF2026 that exploits Bun I/O.

- #link(<Fractional-RSA>)[Fractional RSA], a writeup for a crypto (Cryptography) Homework Challenge in COMP2633 that exploits an interesting variant of RSA.

- My #link(<mathee>)[extended essay in mathematics], for the International Baccalaureate regarding modelling RLC electrical filters with differential equations

- #link(<mathia>)[Throwing a Knife], my exploration for IB Math AA HL into modelling the flight of a tip of a knife in relation to its center of mass.

- #link(<Cioccolato>)[Cioccolato], a writeup for a pentesting challenge in PolyUCTF2026 that uses CSS injection to exifiltrate a password and then performs privillege escalation through a PAM config

- #link(<One-Click-Decryption>)[One Click Decryption], a 4&6s (Forensics) and crypto challenge in PolyUCTF2026 that requires breaking through VMware encryption and recovering BitLocker keys from vTPM/NVRAM.

- #link(<Fire-Drop>)[Fire-Drop], a miscellaneous challenge for FirebirdCTF2026 involving archive manipulation, network traffic analysis and password cracking.

More coming soon!
]
