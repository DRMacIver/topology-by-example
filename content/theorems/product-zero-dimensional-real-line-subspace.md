---
name: Dimension of a product with a subspace of the real line
kind: transfer
operator: product
clauses:
  - [~arg1.zero-dimensional, ~arg1.second-countable, ~arg1.metrizable, ~arg2.embeddable-in-real-line, result.dim-at-most-one]
  - [~arg1.embeddable-in-real-line, ~arg2.zero-dimensional, ~arg2.second-countable, ~arg2.metrizable, result.dim-at-most-one]
status: lean
lean: TopologyByExample.PolishSpaces.dimAtMostOne_prod_realEmbedding
lean_proof: "⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.PolishSpaces.dimAtMostOne_prod_realEmbedding, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.PolishSpaces.dimAtMostOne_realEmbedding_prod⟩"
---
## Statement

The product of a [zero-dimensional](../properties/zero-dimensional.md)
[second-countable](../properties/second-countable.md)
[metrizable](../properties/metrizable.md) space and a
[subspace of the real line](../properties/embeddable-in-real-line.md)
has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Split the real coordinate into rational and irrational levels. Both
pieces of the line are zero-dimensional, since intervals with endpoints
in the other piece give a clopen basis. Products and subspaces preserve
zero-dimensionality, so the product is a union of two zero-dimensional
subspaces.

For a finite open cover, each of these two subspaces has a disjoint clopen
refinement of the restricted cover. Group the pieces by the original cover
member they refine. Within each subspace, extend this finite family to
disjoint open sets in the ambient metric space and intersect them with
their assigned cover members. Such extensions exist by taking the points
strictly nearer to the given piece than to the union of the others, using
the entire space if there is just one nonempty piece. Combine the two
families by taking unions for each cover member. The resulting shrinking
has multiplicity at most two. $\blacksquare$
