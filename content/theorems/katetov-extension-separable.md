---
name: Separability of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.KatetovExtension.separable_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
is [separable](../properties/separable.md)
if and only if $X$ is.

## Proof

A countable dense subset of the [original copy](katetov-extension-embedding.md)
is dense in the extension by [density](katetov-extension-dense.md) of
the copy. Conversely a countable dense subset of the extension has
dense trace on $X$ because the copy is open. $\blacksquare$
