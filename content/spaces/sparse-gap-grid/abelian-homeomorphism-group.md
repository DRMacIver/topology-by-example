---
value: true
status: lean
lean: TopologyByExample.Spaces.SparseGapGrid.abelian
---
The order is determined by the topology. We have $x\le y$ if and only
if $U\cup\{y\}$ is open whenever $U$ is an open neighbourhood of $x$.
Indeed, when $x\le y$ the required sequence tails at every point above
$y$ already lie in $U$.

Conversely, use $U=\uparrow x$, which is open since each sequence is
eventually above its starting point. If $U\cup\{y\}$ is open, then
$y+(n,0)$ and $y+(0,n)$ both belong to $U$ for all sufficiently large
$n$. The first sequence gives the vertical comparison between $x$ and $y$,
and the second gives the horizontal one.

Every homeomorphism is therefore an order automorphism. By the
[cover argument for the gap grid](../gap-grid/uniquely-homogeneous.md),
such maps are translations, which commute. $\blacksquare$
