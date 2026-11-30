---
name: Closed intervals are copies of $[0, 1]$
status: lean
lean: TopologyByExample.LongLine.nonempty_homeomorph_Icc
order: 3
---
## Statement

For $x < y$ in $\Lambda$, the closed interval $[x, y]$, with the subspace topology, is homeomorphic to
$[0, 1]$.

## Proof

[Every nonempty subset of $\Lambda$ with an upper bound has a least upper bound](conditionally-complete.md),
and every nonempty subset with a lower bound has a greatest lower bound, the least upper bound of its
set of lower bounds. By [the result on countable dense subsets](countable-dense-subsets.md) some
countable set meets every open interval $(s, t)$ with $x \le s < t \le y$. So $[x, y]$ is homeomorphic
to $[0, 1]$, by the theorem that
[a closed interval with a countable order-dense subset is an arc](../../../theorems/countable-dense-interval-arc.md).
$\blacksquare$
