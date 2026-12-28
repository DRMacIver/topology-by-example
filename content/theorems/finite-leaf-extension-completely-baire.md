---
name: Complete Baireness of the private sequence extension
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.FiniteLeafExtension.completelyBaire_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of $X$
is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

Each term $d(x,n)$ in every added sequence is isolated.
The original points form a closed copy of $X$.
Apply the [isolated complement criterion](completely-baire-isolated-complement.md). $\blacksquare$
