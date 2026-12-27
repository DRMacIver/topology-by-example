---
name: An L-space in a power of the circle
kind: general
status: lean
lean: TopologyByExample.OpenProblemFrontierSpaces.exists_lSpace_in_circle_power
references:
- {source: moore-l-space-problem, locator: "Theorem 1.3"}
---
## Statement

The product of $\aleph_1$ copies of the circle contains a regular [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) subspace which is [nonseparable](../properties/separable.md) and satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Take the range of the defining map $\beta\mapsto p_\beta$ of [Moore’s L-space](../spaces/moore-zfc-l-space/index.md). The map is [injective](../spaces/moore-zfc-l-space/t2.md) and the topology on the domain is induced by it. Thus the range is homeomorphic to that space and inherits [hereditary Lindelöfness](../spaces/moore-zfc-l-space/hereditarily-lindelof.md) and [nonseparability](../spaces/moore-zfc-l-space/separable.md). Regularity follows from the ambient product.

For a pairwise disjoint family of nonempty relatively open sets, cover their union by those same sets. The union is Lindelöf, so countably many suffice. Disjointness implies that every member is needed. $\blacksquare$
