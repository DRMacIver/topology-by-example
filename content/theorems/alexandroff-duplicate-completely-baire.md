---
name: Complete Baireness of the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.AlexandroffDuplicate.completelyBaire_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$
is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

The inner copy of $X$ is closed, and all outer points are isolated.
Apply the [isolated complement criterion](completely-baire-isolated-complement.md). $\blacksquare$
