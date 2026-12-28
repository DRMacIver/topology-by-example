---
name: 'The $\Delta$ property of the private extension'
kind: transfer
operator: private-extension
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.PrivateExtension.deltaSet_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is a [$\Delta$-space](../properties/delta-set-space.md) if and
only if $X$ is.

## Proof

The projection sending each leaf back to its original point
is a retraction. The leaves are isolated.
Apply the [isolated retract criterion](delta-set-space-isolated-retract.md).
$\blacksquare$
