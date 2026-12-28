---
name: 'The $\Delta$ property in large private extensions'
kind: transfer
operator: large-private-extension
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.LargePrivateExtension.delta_iff
---
## Statement

The [large private extension](../operators/large-private-extension.md)
of $X$ is a [$\Delta$-space](../properties/delta-set-space.md)
if and only if $X$ is.

## Proof

The retraction $i\circ\pi$ has image $i(X)$, and all remaining
points are isolated. Apply the
[isolated complement criterion](delta-set-space-isolated-retract.md).
$\blacksquare$
