---
name: 'Fréchet–Urysohn products with an $\alpha_3$ factor and a core-compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.frechet-urysohn, ~arg1.core-compact, ~arg2.frechet-urysohn, ~arg2.alpha-3, result.frechet-urysohn]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.frechet_core
lean_proof: >-
  fun _ _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.frechet_core
---
## Statement

The [product](../operators/product.md) of two
[Fréchet–Urysohn](../properties/frechet-urysohn.md) spaces is
Fréchet–Urysohn if one factor is [core-compact](../properties/core-compact.md)
and the other has [$\alpha_3$](../properties/alpha-3.md).

## Proof

Let $X$ be the core-compact factor.
For a point $x$ in an open set $U$ of $X$ choose a
neighbourhood [$V\ll U$](../glossary/way-below-relation.md). Every sequence in $V$ clusters in $U$.
Otherwise the open sets containing only finitely many terms would
cover $U$, and finitely many would cover $V$. Use the constant
sequence $V_n=V$ in the
[$\alpha_3$ product criterion](product-alpha-3-frechet-clustering.md).
$\blacksquare$
