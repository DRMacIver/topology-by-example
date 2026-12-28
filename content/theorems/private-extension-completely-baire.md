---
name: Complete Baireness of the private extension
kind: transfer
operator: private-extension
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.PrivateExtension.completelyBaire_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

The leaves $x_0,x_1$ are isolated, and the original copy of $X$ is closed.
Apply the [isolated complement criterion](completely-baire-isolated-complement.md). $\blacksquare$
