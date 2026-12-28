---
value: true
status: lean
lean: TopologyByExample.GolombSheets.closedPseudocharacter
---
Fix $x\in X$. The Golomb space is [countable](../golomb-space/countable.md)
and [Hausdorff](../golomb-space/t2.md), so for each integer other than
$p(x)$ choose an open neighbourhood of $p(x)$ whose closure misses
that integer. The closures of their inverse images intersect inside
$p^{-1}\{p(x)\}$. For even $p(x)$ this is already a singleton. For
odd $p(x)$ in sheet $i$, include $O_i$ among the neighbourhoods.
Every other point of that fibre lies in a disjoint open set $O_j$
and so misses $\overline{O_i}$. $\blacksquare$
