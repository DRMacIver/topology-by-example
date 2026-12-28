---
name: 'The $\Delta$ property of the open extension'
kind: transfer
operator: open-extension
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.OpenExtension.deltaSet_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$
is a [$\Delta$-space](../properties/delta-set-space.md) if and
only if $X$ is.

## Proof

The original space is open and the complement is the single
added point.
Apply the [finite complement criterion](delta-set-space-open-finite-complement.md).
$\blacksquare$
