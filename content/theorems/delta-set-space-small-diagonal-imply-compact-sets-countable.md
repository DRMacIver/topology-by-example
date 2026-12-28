---
name: 'Compact subsets of $\Delta$-spaces with a small diagonal'
kind: implication
hypotheses: [delta-set-space, small-diagonal]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.DeltaSetSpace.compactSetsCountable_of_smallDiagonal
---
## Statement

A [$\Delta$-space](../properties/delta-set-space.md) with a
[small diagonal](../properties/small-diagonal.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Each compact subset inherits the
[$\Delta$ property](delta-set-space-continuous-injections.md) and
the [small diagonal](small-diagonal-injections.md).
If uncountable it would admit the
[closed binary tree](compact-small-diagonal-cardinality.md)
with disjoint children at every node. Two different branches have
disjoint intersections, contrary to the
[binary tree obstruction for $\Delta$-spaces](delta-set-space-no-binary-tree.md).
$\blacksquare$
