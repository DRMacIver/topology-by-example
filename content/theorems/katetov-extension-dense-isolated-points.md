---
name: Density of isolated points in the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: dense-isolated-points
status: lean
lean: TopologyByExample.KatetovExtension.denseIsolated_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
has [dense isolated points](../properties/dense-isolated-points.md)
if and only if $X$ does.

## Proof

The [open copy](katetov-extension-embedding.md) of $X$ has exactly
the same isolated points as the whole extension. Indeed, no added
point can be isolated because the copy is
[dense](katetov-extension-dense.md). Density of the isolated points
in the copy is therefore equivalent to density in the whole space. $\blacksquare$
