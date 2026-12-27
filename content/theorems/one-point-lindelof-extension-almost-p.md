---
name: 'The almost P property of a one-point Lindelöf extension'
kind: transfer
operator: one-point-lindelof-extension
rule: iff-all
property: almost-p-space
status: lean
lean: TopologyByExample.LindelofExtension.almostP_iff
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ is an [almost P-space](../properties/almost-p-space.md)
if and only if $X$ is an almost P-space.

## Proof

The property passes to the [open subspace](open-subspace-almost-p-space.md) $X$.
Conversely, suppose $X$ is an almost P-space and let $G$ be a nonempty
$G_\delta$ subset of $L(X)$. If $G$ meets $X$, its trace has nonempty interior
in $X$ and hence in $L(X)$. Otherwise $G=\{\infty\}$. In this case
[$X$ is countable](one-point-lindelof-extension-gdelta.md), so $G$ is open. $\blacksquare$
