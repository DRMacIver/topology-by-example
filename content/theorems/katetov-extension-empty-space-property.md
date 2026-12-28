---
name: Emptiness of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: empty-space-property
status: lean
lean: TopologyByExample.KatetovExtension.empty_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
is [empty](../properties/empty-space-property.md)
if and only if $X$ is.

## Proof

If the extension is empty, its subspace $X$ is empty. Conversely,
the [density](katetov-extension-dense.md) of the original copy
prevents any point from being added to the empty space. $\blacksquare$
