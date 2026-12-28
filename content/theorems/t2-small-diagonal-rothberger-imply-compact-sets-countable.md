---
name: Compact subsets of Rothberger spaces with a small diagonal
kind: implication
hypotheses: [t2, small-diagonal, rothberger]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.SmallDiagonal.compactSetsCountable_of_rothberger
---
## Statement

A [Hausdorff](../properties/t2.md) [Rothberger](../properties/rothberger.md)
space with a [small diagonal](../properties/small-diagonal.md)
has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Every compact subspace is closed. To obtain Rothberger selections there,
extend each cover to the ambient space by adjoining the complement of
the subspace to the open sets representing its members.
Hence the compact subspace is [scattered](compact-t2-rothberger-implies-scattered.md).
It is regular and Lindelöf and
[inherits a small diagonal](small-diagonal-injections.md),
so [it is countable](lindelof-regular-scattered-small-diagonal-imply-countable.md).
$\blacksquare$
