---
name: Nonempty products reflect torsion-free homology
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~result.torsion-free-homology, arg2.torsion-free-homology]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CWComplexes.prod_torsionFreeHomology_reflect
---
## Statement

For nonempty $X$ and $Y$, [torsion-free homology](../properties/torsion-free-homology.md)
of the [product](../operators/product.md) $X \times Y$ implies the same property for $X$ and $Y$.

## Proof

Each projection has a continuous section obtained by fixing a point
of the other factor. In each degree the induced maps on singular homology
with $\mathbb Z$ coefficients thus exhibit the homology of the retract as
a direct summand of the homology of the product.
A subgroup of a torsion-free group is torsion-free. $\blacksquare$
