---
name: 'The $\Delta$ property of the Alexandroff duplicate'
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.AlexandroffDuplicate.deltaSet_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$
is a [$\Delta$-space](../properties/delta-set-space.md) if and
only if $X$ is.

## Proof

Projection to the inner copy is a retraction. Every outer point
is isolated.
Apply the [isolated retract criterion](delta-set-space-isolated-retract.md).
$\blacksquare$
