---
name: Countable networks in the free topological group
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.countable-network, result.countable-network]
  - [~arg1.completely-regular, ~result.countable-network, arg1.countable-network]
status: lean
lean: TopologyByExample.FreeTopGroup.network_transfer
---
## Statement

If $X$ has a [countable network](../properties/countable-network.md), so does its
[free topological group](../operators/free-topological-group.md) $F(X)$.
The converse holds for [completely regular](../properties/completely-regular.md) $X$.

## Proof

A countable network passes to [finite powers](countable-network-product.md).
Their [word maps](topological-group-word-images.md) cover $F(X)$,
so the [continuous image theorem](countable-network-images.md) gives
a countable network in $F(X)$.

Conversely, the generator map is continuous and injective. Every
continuous real function extends along it. For completely regular $X$
these functions induce the topology of $X$, so the generator map
is an embedding. Restrict a countable network to the image. $\blacksquare$
