---
name: Bounds on cardinality for products at $2^{\mathfrak{c}}$
kind: transfer
operator: product
lean_universe: shared
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.cardinality-at-most-2-to-c
  - arg1.cardinality-at-most-2-to-c
- - ~result.cardinality-at-most-2-to-c
  - arg2.cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.Factors.Product.cardTwoC
lean_proof: ⟨fun h ↦ (TopologyByExample.Factors.Product.cardTwoC h).1, fun h ↦ (TopologyByExample.Factors.Product.cardTwoC
  h).2⟩
---
## Statement

Suppose $X$ and $Y$ are nonempty. If the [product](../operators/product.md) $X\times Y$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md), then both $X$ and $Y$ have cardinality at most $2^{\mathfrak{c}}$.

## Proof

Fix one coordinate to embed the other factor as a subspace. An injection into the ambient space gives the same cardinal bound on its domain. $\blacksquare$
