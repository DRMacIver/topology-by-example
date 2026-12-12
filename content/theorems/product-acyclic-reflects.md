---
name: Nonempty products reflect acyclicity
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~result.acyclic, arg1.acyclic]
  - [~result.acyclic, arg2.acyclic]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CWComplexes.prod_acyclic_reflect
---
## Statement

For nonempty $X$ and $Y$, [acyclicity](../properties/acyclic.md)
of the [product](../operators/product.md) $X \times Y$ implies the same property for $X$ and $Y$.

## Proof

Each projection has a continuous section obtained by fixing a point
of the other factor. In each degree the induced maps on singular homology
with $\mathbb Z$ coefficients thus exhibit the homology of the retract as
a direct summand of the homology of the product.
Vanishing in positive degrees therefore passes to the retract. Path connectedness also passes to it by continuity and surjectivity. $\blacksquare$
