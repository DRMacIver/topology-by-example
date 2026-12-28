---
name: Complete Baireness of the closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.ClosedExtension.completelyBaire_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$
is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

The new point is isolated and its complement is a closed copy of $X$.
Apply the [isolated complement criterion](completely-baire-isolated-complement.md). $\blacksquare$
