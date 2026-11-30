---
value: true
status: lean
lean: TopologyByExample.LongLine.instPathPreconnectedSpace
---
[Every nonempty subset of $\Lambda$ with an upper bound has a least upper bound](results/conditionally-complete.md),
and every nonempty subset $S$ with a lower bound has a greatest lower bound, namely the least upper
bound of the set of lower bounds of $S$, which is nonempty and bounded above by any element of $S$.
For all $a, b \in \Lambda$ there is a countable set meeting every open interval $(x, y)$ with
$a \le x < y \le b$, by [the result on countable dense subsets](results/countable-dense-subsets.md).
So $\Lambda$ is path connected, by the theorem that
[a conditionally complete linearly ordered space whose closed intervals have countable order-dense subsets is path connected](../../theorems/countable-dense-intervals-path-connected.md).
$\blacksquare$
