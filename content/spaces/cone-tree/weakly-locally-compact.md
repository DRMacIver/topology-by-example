---
value: false
status: lean
lean: TopologyByExample.ConeTree.not_weaklyLocallyCompact
---
Any neighbourhood of the root contains a cone $C(x)$. Starting
at $x$, repeatedly append $(0,0)$ to form an infinite branch.
Choose a positive $N$ larger than all the natural number coordinates appearing
in $x$. At every word $z$ the [basic neighbourhood](first-countable.md)
$D_N(z)$ meets the branch at most in $z$, since every other word
of this neighbourhood has a coordinate at least $N$. Thus the
branch is closed and discrete, and no compact set contains it.
$\blacksquare$
