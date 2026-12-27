---
name: 'The $T_1$ condition on a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.DiscreteTailExtension.t1_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [$T_1$](../properties/t1.md) if and only if $X$ is.

## Proof

Each leaf singleton is clopen. A root singleton is closed in the
extension exactly when it is closed in $X$, since the roots form
a closed subspace. $\blacksquare$
