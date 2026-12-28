---
name: 'The $\Delta$ property of the discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.DiscreteTailExtension.deltaSet_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$
is a [$\Delta$-space](../properties/delta-set-space.md) if and
only if $X$ is.

## Proof

The projection to the roots is a retraction, and the leaves are
isolated.
Apply the [isolated retract criterion](delta-set-space-isolated-retract.md).
$\blacksquare$
