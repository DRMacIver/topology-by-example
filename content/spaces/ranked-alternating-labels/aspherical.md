---
value: true
status: lean
lean: TopologyByExample.RankAlternating.aspherical
---
The [sheets](t0.md) give a covering $E\to X$.
For a compact subset $K$ of $E$, finitely many positive tests
cover $K$. Take $m$ larger than all the positions tested. Every
word in $K$ has level less than $m$.

Erase the entries through position $m$, then put $1$ at $m$.
The first word is valid at level $m+1$. For the second, at
level $m$, use rank zero through $m$ with label $1$ and increase
both original ranks by one thereafter, moving their labels with
them. The operations are continuous, and the erased word is a
specialisation of both the input and the second word. These
comparisons supply homotopies by taking the more specialised word
at one endpoint and the other word for all remaining times.

The last map lands in the [contractible chart](locally-contractible.md)
prescribing $1$ at $m$. This contracts the inclusion of $K$ in $E$.
Apply this to pairs of points and images of spheres. The covering
space is path connected and weakly contractible, since contracting
a sphere map extends it over a ball. The covering preserves homotopy
groups in all degrees above one. $\blacksquare$
