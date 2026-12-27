---
name: 'Countable sets are closed in every cocountable refinement'
kind: transfer
operator: cocountable-refinement
clauses:
  - [result.countable-sets-closed]
status: lean
lean: TopologyByExample.CocountableRefinement.countableSetsClosed
---
## Statement

In the [cocountable refinement](../operators/cocountable-refinement.md)
of any space [every countable set is closed](../properties/countable-sets-closed.md).

## Proof

The complement of a countable set $C$ is the basic open set $X\setminus C$. $\blacksquare$
