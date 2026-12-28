---
name: 'The $\Delta$ property of the one-point compactification'
kind: transfer
operator: one-point-compactification
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.DeltaSetSpace.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of $X$
is a [$\Delta$-space](../properties/delta-set-space.md) if and
only if $X$ is.

## Proof

The original space is open with just the point at infinity outside it.
Apply the [finite complement criterion](delta-set-space-open-finite-complement.md).
$\blacksquare$
