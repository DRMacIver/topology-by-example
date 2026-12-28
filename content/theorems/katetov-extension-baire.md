---
name: Baireness of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: baire
status: lean
lean: TopologyByExample.KatetovExtension.baire_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
is [Baire](../properties/baire.md)
if and only if $X$ is.

## Proof

A [dense Baire subspace](baire-dense-subspace.md) makes the whole
space Baire. Conversely every open subspace of a Baire space is
Baire. The original copy is [open](katetov-extension-embedding.md)
and [dense](katetov-extension-dense.md). $\blacksquare$
