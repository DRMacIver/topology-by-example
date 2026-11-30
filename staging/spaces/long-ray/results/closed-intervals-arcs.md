---
name: Closed intervals are copies of $[0, 1]$
status: lean
lean: TopologyByExample.LongRay.nonempty_homeomorph_Icc
order: 3
---
## Statement

For $p < q$ in $L$, the closed interval $[p, q]$, with the subspace topology, is homeomorphic to
$[0, 1]$.

## Proof

[Every nonempty subset of $L$ with an upper bound has a least upper bound](conditionally-complete.md),
and every nonempty subset $S$ with a lower bound has a greatest lower bound, the least upper bound of
the set of lower bounds of $S$ (which contains $0$ and is bounded above by any element of $S$). By
[the result on countable dense subsets](countable-dense-subsets.md) there is a countable set meeting
every open interval $(x, y)$ with $p \le x < y \le q$. So $[p, q]$ is homeomorphic to $[0, 1]$, by the
theorem that
[a closed interval with a countable order-dense subset is an arc](../../../theorems/countable-dense-interval-arc.md).
$\blacksquare$
