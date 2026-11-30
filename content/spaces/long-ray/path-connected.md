---
value: true
status: lean
lean: TopologyByExample.LongRay.instPathPreconnectedSpace
---
[Every nonempty subset of $L$ with an upper bound has a least upper bound](results/conditionally-complete.md),
and every nonempty subset $S$ with a lower bound has a greatest lower bound, namely the least upper
bound of the set of lower bounds of $S$, which contains $0$ and is bounded above by any element of $S$.
For all $p, q \in L$ there is a countable set $D$ meeting every open interval $(x, y)$ with
$p \le x < y \le q$, by [the result on countable dense subsets](results/countable-dense-subsets.md).
So $L$ is path connected, by the theorem that
[a conditionally complete linearly ordered space whose closed intervals have countable order-dense subsets is path connected](../../theorems/countable-dense-intervals-path-connected.md).
$\blacksquare$
