---
name: Complete Baireness of the one-point Lindelöf extension
kind: transfer
operator: one-point-lindelof-extension
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.LindelofExtension.completelyBaire_iff
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md) of $X$
is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

The original copy of $X$ is open and its complement is the singleton
$\{\infty\}$.
Apply the [closed point criterion](completely-baire-adjoin-closed-point.md). $\blacksquare$
