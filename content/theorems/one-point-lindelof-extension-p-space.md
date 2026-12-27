---
name: 'One-point Lindelöf extensions of P-spaces'
kind: transfer
operator: one-point-lindelof-extension
rule: iff-all
property: p-space
status: lean
lean: TopologyByExample.LindelofExtension.pSpace_iff
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md) $L(X)$ is
a [P-space](../properties/p-space.md) if and only if $X$ is a P-space.

## Proof

Suppose $X$ is a P-space. A countable intersection of open sets in $L(X)$ has
open trace on $X$. If it contains the added point, its complement is a countable
union of countable sets. Thus the intersection is open.
Conversely, the P-space property passes to every subspace. $\blacksquare$
