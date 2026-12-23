---
name: Dimension of products with discrete or compact zero-dimensional factors
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - ~arg2.dim-at-most-one
  - result.dim-at-most-one
- - ~arg1.discrete
  - ~arg2.finite-dimensional
  - result.finite-dimensional
- - ~arg1.compact
  - ~arg1.zero-dimensional
  - ~arg2.compact
  - ~arg2.dim-at-most-one
  - result.dim-at-most-one
- - ~arg1.compact
  - ~arg1.zero-dimensional
  - ~arg2.compact
  - ~arg2.finite-dimensional
  - result.finite-dimensional
exchange: true
status: lean
lean: TopologyByExample.PolishSpaces.prod_dimAtMostOne_of_discrete
lean_proof: ⟨fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_dimAtMostOne_of_discrete, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_finiteDimensional_of_discrete, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.PolishSpaces.prod_dimAtMostOne_of_compact_zeroDimensional_compact, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.PolishSpaces.prod_finiteDimensional_of_compact_zeroDimensional_compact⟩
---
## Statement

The covering dimension bound $\dim \le 1$ and [finite-dimensionality](../properties/finite-dimensional.md) are preserved under multiplication on the left by any [discrete](../properties/discrete.md) space, and under multiplication of a [compact](../properties/compact.md) space on the left by a compact [zero-dimensional](../properties/zero-dimensional.md) space.

The same holds with the two factors exchanged.

## Proof

A product with a discrete factor decomposes into clopen fibres homeomorphic to the second factor; for a compact zero-dimensional factor, compactness refines any finite open cover over a finite clopen partition of the first factor.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
