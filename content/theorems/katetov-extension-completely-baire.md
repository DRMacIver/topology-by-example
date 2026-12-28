---
name: Complete Baireness of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.KatetovExtension.completelyBaire_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

The [remainder](katetov-extension-remainder.md) is discrete, so
completely Baire. If $X$ is completely Baire, the
[open neighbourhood criterion](completely-baire-open-outside.md)
applies to the remainder and the open copy of $X$. The converse
uses [open heredity](completely-baire-gdelta.md). $\blacksquare$
