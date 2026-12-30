---
name: 'Every nonempty open part of the square contains a closed discrete set of size continuum'
order: 4
status: lean
lean: TopologyByExample.NodecOrbit.example_extent
---
## Statement

Let $X$ be [the space](../index.md). Every nonempty open subspace of $X^2$
contains a relatively closed discrete set of cardinality at least
$\mathfrak c$.

## Proof

The [shifted tail relation](../../../theorems/boolean-patches-extent.md)
gives an uncountable closed discrete subset of the open subspace.
By [CH](../../../axioms/ch.md) it has cardinality at least $\mathfrak c$. $\blacksquare$
