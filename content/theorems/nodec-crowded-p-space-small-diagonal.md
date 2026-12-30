---
name: Crowded nodec Hausdorff P-spaces have a small diagonal
kind: implication
hypotheses: [t2, p-space, nodec, ~has-isolated-point]
conclusion: small-diagonal
status: lean
lean: TopologyByExample.ColourGraph.small_diagonal_of_nodec
---
## Statement

Every [Hausdorff](../properties/t2.md) [P-space](../properties/p-space.md)
with no [isolated points](../properties/has-isolated-point.md) and
all [nowhere dense subsets closed](../properties/nodec.md) has
a [small diagonal](../properties/small-diagonal.md).

## Proof

In a crowded $T_1$ space every discrete subspace is nowhere dense.
If it were dense in a nonempty open set, a point of the subspace
there could be isolated in the open set as well, since singletons
are closed. Thus here every discrete subspace is closed.

Given an uncountable subset $S$ of the deleted square, thin its
first projection to a closed discrete set while retaining
uncountably many pairs. A countable projection already works,
since all countable sets in a Hausdorff P-space are closed and [discrete](p-space-countable-discrete.md).
Otherwise take an [uncountable discrete subset](uncountable-discrete-subset-hausdorff-p-space.md)
of the projection and retain all pairs projecting into it.
Do the same for the second projection of the remaining family.
The resulting family lies in a product of two closed discrete
subspaces. Every subset of this product is closed in the square,
so its closure misses the diagonal. $\blacksquare$
