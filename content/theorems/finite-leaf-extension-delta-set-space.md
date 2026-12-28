---
name: 'The $\Delta$ property of the private sequence extension'
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.FiniteLeafExtension.deltaSet_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of $X$
is a [$\Delta$-space](../properties/delta-set-space.md) if and
only if $X$ is.

## Proof

Collapse each added sequence onto its original point. This gives
a retraction, and each term of an added sequence is isolated.
Apply the [isolated retract criterion](delta-set-space-isolated-retract.md).
$\blacksquare$
