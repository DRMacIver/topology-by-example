---
name: Complete Baireness of the discrete tail extension
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.DiscreteTailExtension.completelyBaire_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$
is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

The roots form a closed copy of $X$ and every point in the added
rows is isolated.
Apply the [isolated complement criterion](completely-baire-isolated-complement.md). $\blacksquare$
