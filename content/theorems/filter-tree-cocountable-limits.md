---
name: 'Filter trees of cocountable sets on an uncountable alphabet have no small diagonal'
kind: general
concerns: {properties: [small-diagonal, lindelof]}
status: lean
lean: TopologyByExample.FilterTree.not_small_diagonal
---
## Statement

If the alphabet of a [filter tree](filter-tree-monotonically-normal.md)
is uncountable and each filter member has countable complement,
the tree has no [small diagonal](../properties/small-diagonal.md).

## Proof

Map each letter to its one-letter word. Every neighbourhood of the
root contains all but countably many of these words, so the map
converges to the root along the cocountable filter. In a space with
a small diagonal [such a map has countable range](small-diagonal-cocountable-limits.md),
contrary to injectivity. $\blacksquare$
