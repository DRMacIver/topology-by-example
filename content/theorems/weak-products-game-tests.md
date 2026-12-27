---
name: 'Three factorwise tests for weak products'
kind: general
concerns: {properties: [proximal, w-space, embeds-in-w-group, t1]}
status: lean
lean: TopologyByExample.WeakProduct.game_tests
---
## Statement

A [weak product](weak-products-normality.md) is a
[$W$-space](../properties/w-space.md) if and only if all its
factors are. The same equivalence holds for
[embedding in a topological $W$-group](../properties/embeds-in-w-group.md).
For [T₁](../properties/t1.md) factors it also holds for
[proximality](../properties/proximal.md).

## Proof

*From the factors to the weak product.* The weak product lies in
the countable-support product about the same centre. Apply the
results on [neighbourhood strategies](sigma-products-w-spaces.md)
and [group embeddings](sigma-products-w-groups.md). The
[proximal game result](sigma-products-proximal.md) applies because
finite supports are closed under taking subsets.

*From the weak product to the factors.* Each factor is a subspace
by varying just its own coordinate. Neighbourhood strategies
restrict to subspaces, and embeddings restrict as well. For T₁
factors this subspace is closed, since all the other entries are
fixed. Restrict the winning uniformity and entourage strategy to
that subspace. If the restricted balls have a common point then
so do the original balls, hence the replies converge. Closedness
keeps the limit in the subspace. $\blacksquare$
