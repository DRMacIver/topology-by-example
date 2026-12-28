---
name: 'Embedding subspaces of Σ-products in topological W-groups'
kind: general
concerns: {properties: [w-space, embeds-in-w-group, admits-topological-group-structure]}
status: lean
lean: TopologyByExample.WeakProduct.Games.wGroup_of_countable_support
---
## Statement

If each $X_i$ [embeds in a topological $W$-group](../properties/embeds-in-w-group.md),
then so does every subspace of any
[$\Sigma$-product](sigma-products-w-spaces.md) of the $X_i$.

## Proof

Let $b$ be the centre and translate each embedding $X_i\to G_i$
on the left so that $b_i$ maps to the identity. The product of
these embeddings restricts to an embedding into the subgroup of
$\prod_i G_i$ consisting of tuples with at most countably many
nonidentity entries. This subgroup is a
[$W$-space](sigma-products-w-spaces.md) with its subspace topology. $\blacksquare$
