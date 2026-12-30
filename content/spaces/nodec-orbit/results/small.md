---
name: 'Projectively Hurewicz spaces with a continuous injection into the space are countable'
order: 2
status: lean
lean: TopologyByExample.NodecOrbit.small
---
## Statement

Every [projectively Hurewicz](../../../properties/projectively-hurewicz.md)
space admitting a continuous injection into [the space](../index.md)
is countable.

## Proof

Compose the injection with the continuous map to ordinary Baire
space. If the domain were uncountable, its image would be an
uncountable subset of $S$ and therefore itself a Luzin set.
This separable metrizable image
[fails Hurewicz selection](../../../theorems/luzin-not-hurewicz.md),
a contradiction. $\blacksquare$

In particular every projectively Hurewicz subspace is countable.
