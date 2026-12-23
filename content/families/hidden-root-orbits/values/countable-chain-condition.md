---
property: countable-chain-condition
value: true
status: lean
lean: TopologyByExample.HiddenValues.Swap.ccc
lean_proof: "fun S hS hd ↦ TopologyByExample.HiddenValues.Swap.ccc S hS hd"
---
The space $X$ is homeomorphic to a dense subspace of $C^T$. So it [satisfies the countable chain condition](../../../theorems/ccc-dense-subspace.md), since [products of separable spaces do](../../../theorems/products-separable-spaces-countable-chain-condition.md). By the [third property](../index.md) the labels have dense layers, and $P$ is countable. So the countable chain condition [also holds in the layered topology](../../../theorems/layered-topology-countable-chain-condition.md).

Let $\mathcal S$ be a family of disjoint nonempty open sets of orbits. For every $S\in\mathcal S$ there is a nonempty set $G_S\subseteq X$, open in the layered topology, with $G_S^*\subseteq S$. For different $S,S'\in\mathcal S$ the open set $G_S\cap G_{S'}$ contains no orbit, so it is empty by the [third property](../index.md). Hence $\mathcal S$ is countable. $\blacksquare$
