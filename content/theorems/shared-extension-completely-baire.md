---
name: Complete Baireness of the shared extension
kind: transfer
operator: shared-extension
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.SharedExtension.completelyBaire_iff
---
## Statement

The [shared extension](../operators/shared-extension.md) of $X$
is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

The leaves and all shared points are isolated. Their complement
is the closed copy of $X$.
Apply the [isolated complement criterion](completely-baire-isolated-complement.md). $\blacksquare$
