---
name: Countable networks in the free abelian topological group
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.countable-network, result.countable-network]
  - [~arg1.completely-regular, ~result.countable-network, arg1.countable-network]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.network_transfer
---
## Statement

If $X$ has a [countable network](../properties/countable-network.md), so does its
[free abelian topological group](../operators/free-abelian-topological-group.md) $A(X)$.
The converse holds for [completely regular](../properties/completely-regular.md) $X$.

## Proof

A countable network passes to [finite powers](countable-network-product.md).
Their [word maps](topological-group-word-images.md) cover $A(X)$,
so the [continuous image theorem](countable-network-images.md) gives
a countable network in $A(X)$.

Conversely, the generator map is continuous and injective. Every
continuous real function extends along it. For completely regular $X$
these functions induce the topology of $X$, so the generator map
is an embedding. Restrict a countable network to the image. $\blacksquare$
