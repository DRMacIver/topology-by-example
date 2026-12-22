---
name: 'Local injective path connectedness of a product with a discrete first factor'
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, arg1.empty-space-property, ~result.locally-injectively-path-connected, arg2.locally-injectively-path-connected]
exchange: true
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnected_of_discrete_prod
lean_proof: "fun _ _ ↦ by rcases isEmpty_or_nonempty X with h | h; exacts [.inl h, .inr (TopologyByExample.locallyInjectivelyPathConnected_of_discrete_prod (X := X))]"
---
## Statement

If $X$ is nonempty and [discrete](../properties/discrete.md) and the [product](../operators/product.md) $X \times Y$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md), then $Y$ is locally injectively path connected.

The same holds with the two factors exchanged.

## Proof

Let $d \in X$. The map $y \mapsto (d, y)$ is a homeomorphism from $Y$ onto the open subspace $\{d\} \times Y$ of $X \times Y$. Every open subspace of a locally injectively path connected space is locally injectively path connected, since
the definition gives open injectively path connected neighbourhoods inside every open set.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
