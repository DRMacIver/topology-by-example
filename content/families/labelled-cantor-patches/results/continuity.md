---
name: 'Continuity in the labels on almost every full fibre'
order: 15
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.System.Rich.discontinuities
---
## Statement

Let $f:K\to Z$ be continuous into a second countable regular space.
Except at countably many full fibres the function
$y\mapsto f(a,y)$ on the original label space $Y$ is continuous.

## Proof

Fix a countable base for $Z$. If continuity fails on a full
fibre, choose $y$ and basic opens $B,W$ with
$$
f(a,y)\in B,\qquad \overline B\subseteq W,\qquad
\forall n\ \exists z\in U_n(y)\quad f(a,z)\notin W.
$$
Indeed, take a basic neighbourhood $W$ witnessing discontinuity
and shrink it by regularity.

If this happens on uncountably many full fibres, fix the same
$y,B,W$ on an uncountable set $S$ of codes. In the even rows take
the points $(a,y)$ above $S$. In odd row $n$ take points $(a,z)$
above $S$ as in the display. By [selection near $y$](selection.md)
one can choose a sequence through the rows converging in $X$.
Its limit belongs to the closed carrier. The image sequence
converges in $Z$, yet the limit must lie both in $\overline B$
and outside $W$, a contradiction. $\blacksquare$
