---
name: Nondegeneracy of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: nondegenerate
status: lean
lean: TopologyByExample.KatetovExtension.nontrivial_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
is [nondegenerate](../properties/nondegenerate.md)
if and only if $X$ is.

## Proof

An [embedding](katetov-extension-embedding.md) preserves distinct
points. Conversely if $X$ has at most one point then it is Hausdorff.
Its copy is therefore closed in the
[Hausdorff extension](katetov-extension-t2.md), so by
[density](katetov-extension-dense.md) it is the whole space. $\blacksquare$
