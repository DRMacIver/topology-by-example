---
name: Nonempty products reflect trivial first homology
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~result.trivial-first-homology, arg2.trivial-first-homology]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CWComplexes.prod_trivialFirstHomology_reflect
---
## Statement

For nonempty $X$ and $Y$, [trivial first homology](../properties/trivial-first-homology.md)
of the [product](../operators/product.md) $X \times Y$ implies the same property for $X$ and $Y$.

## Proof

Each projection has a continuous section obtained by fixing a point
of the other factor. In each degree the induced maps on singular homology
with $\mathbb Z$ coefficients thus exhibit the homology of the retract as
a direct summand of the homology of the product.
In particular, vanishing in degree one passes to the retract. $\blacksquare$
