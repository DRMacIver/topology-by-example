---
name: The free abelian topological group carries a compatible group structure
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [result.admits-topological-group-structure]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.groupable
---
## Statement

For every space $X$, the [free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$ admits a [topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Addition of formal integer combinations and negation are continuous
because the topology is a group topology by construction. $\blacksquare$
