---
name: 'The $T_0$ condition on a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.DiscreteTailExtension.t0_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [$T_0$](../properties/t0.md) if and only if $X$ is.

## Proof

If $X$ is $T_0$, pull back a distinguishing open set to distinguish
two roots. A leaf is distinguished from any other point by its open
singleton. Conversely, $X$ is a subspace of the extension. $\blacksquare$
