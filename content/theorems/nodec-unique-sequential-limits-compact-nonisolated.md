---
name: 'Compact sets in nodec spaces with unique sequential limits'
kind: general
concerns:
  properties: [unique-sequential-limits, nodec]
status: lean
lean: TopologyByExample.NodecSpace.finite_nonisolated_of_unique
---
## Statement

In a [nodec](../properties/nodec.md) space $X$ with
[unique sequential limits](../properties/unique-sequential-limits.md),
every compact set contains only finitely many nonisolated points of $X$.

## Proof

If a compact set contained infinitely many nonisolated points, they
would include an [infinite discrete set](unique-sequential-limits-infinite-discrete-subset.md).
This set is [closed](nodec-td-discrete-closed.md), since $X$ is
[$T_1$](unique-sequential-limits-implies-t1.md) and hence $T_D$.
A compact set cannot contain an infinite closed discrete subspace. $\blacksquare$
