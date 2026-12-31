---
name: A global cocountable coarsening contains no Cantor set
kind: transfer
operator: global-cocountable-coarsening
clauses:
  - [~result.contains-cantor-set]
status: lean
lean: TopologyByExample.CocountableOpens.not_containsCantorSet
---
## Statement

For every space $X$, its
[global cocountable coarsening](../operators/global-cocountable-coarsening.md)
[contains no Cantor set](../properties/contains-cantor-set.md).

## Proof

Every Hausdorff subspace of the coarsening is
[countable](global-cocountable-coarsening-hausdorff-subspaces.md).
Indeed, two nonempty disjoint open sets in the subspace have
countable complements whose union covers the subspace.
The [Cantor set](../spaces/cantor-set/index.md) is Hausdorff and
[uncountable](../spaces/cantor-set/countable.md). $\blacksquare$
