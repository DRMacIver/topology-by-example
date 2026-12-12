---
name: Nonempty products reflect finitely generated total homology
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~result.finitely-generated-homology, arg1.finitely-generated-homology]
  - [~result.finitely-generated-homology, arg2.finitely-generated-homology]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CWComplexes.prod_finitelyGeneratedHomology_reflect
---
## Statement

For nonempty $X$ and $Y$, [finitely generated total homology](../properties/finitely-generated-homology.md)
of the [product](../operators/product.md) $X \times Y$ implies the same property for $X$ and $Y$.

## Proof

Each projection has a continuous section obtained by fixing a point
of the other factor. In each degree the induced maps on singular homology
with $\mathbb Z$ coefficients thus exhibit the homology of the retract as
a direct summand of the homology of the product.
Thus the projections on homology are surjective, so images of finite
generating sets generate and the same degree bound works. $\blacksquare$
