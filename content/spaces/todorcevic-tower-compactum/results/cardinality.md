---
name: Cardinality
status: lean
lean: TopologyByExample.TodorcevicPairs.Tower.cardinality
---
## Statement

The space $X$ has cardinality $\mathfrak c$.

## Proof

By [boundedness](bounded.md), each support lies in an initial segment
of cardinality $\kappa<\mathfrak t$. Such a segment has
[at most $\mathfrak c$ subsets](../../../theorems/two-power-below-tower-number.md).
There are only $\mathfrak t$ segments to consider and
[$\mathfrak t\le\mathfrak c$](../../../theorems/tower-number-at-most-continuum.md).
Conversely, a compact Hausdorff space is countably compact and Urysohn,
so if its cardinality is less than $\mathfrak c$ it is
[scattered](../../../theorems/countably-compact-urysohn-cardinality-less-than-c-implies-scattered.md).
The space $X$ is [compact](../compact.md), [Hausdorff](../t2.md) and
[not scattered](../scattered.md). $\blacksquare$
