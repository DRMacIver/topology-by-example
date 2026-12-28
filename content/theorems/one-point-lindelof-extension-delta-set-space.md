---
name: 'The $\Delta$ property of the one-point Lindelöf extension'
kind: transfer
operator: one-point-lindelof-extension
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.LindelofExtension.deltaSet_iff
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md) of $X$
is a [$\Delta$-space](../properties/delta-set-space.md) if and
only if $X$ is.

## Proof

The original space is open and its complement is the singleton
$\{\infty\}$.
Apply the [finite complement criterion](delta-set-space-open-finite-complement.md).
$\blacksquare$
