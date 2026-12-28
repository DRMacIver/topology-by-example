---
name: Compact subsets of nodec spaces with a small diagonal
kind: implication
hypotheses: [small-diagonal, nodec]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.SmallDiagonal.compactSetsCountable_of_nodec
---
## Statement

A [nodec](../properties/nodec.md) space with a
[small diagonal](../properties/small-diagonal.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Every compact subspace inherits the [nodec property](subspace-nodec.md)
and the [small diagonal](small-diagonal-injections.md). Since it is
countably compact, [it is countable](countably-compact-nodec-small-diagonal-imply-countable.md).
$\blacksquare$
