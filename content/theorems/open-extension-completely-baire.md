---
name: Complete Baireness of the open extension
kind: transfer
operator: open-extension
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.OpenExtension.completelyBaire_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$
is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

The original space is open in the extension and the only other point
is the new closed point.
Apply the [closed point criterion](completely-baire-adjoin-closed-point.md). $\blacksquare$
