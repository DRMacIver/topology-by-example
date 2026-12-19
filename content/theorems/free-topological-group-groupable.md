---
name: The free topological group carries a compatible group structure
kind: transfer
operator: free-topological-group
clauses:
  - [result.admits-topological-group-structure]
status: lean
lean: TopologyByExample.FreeTopGroup.groupable
---
## Statement

For every space $X$, the [free topological group](../operators/free-topological-group.md)
$F(X)$ admits a [topological group structure](../properties/admits-topological-group-structure.md).

## Proof

The group operation is concatenation followed by reduction. The topology
is a group topology by construction, so this operation and inversion are
continuous. $\blacksquare$
