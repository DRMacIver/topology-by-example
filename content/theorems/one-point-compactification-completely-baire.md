---
name: Complete Baireness of the one-point compactification
kind: transfer
operator: one-point-compactification
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of $X$
is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

The copy of $X$ is open and only the point at infinity lies outside it.
Apply the [closed point criterion](completely-baire-adjoin-closed-point.md). $\blacksquare$
