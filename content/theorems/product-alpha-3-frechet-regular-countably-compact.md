---
name: 'Fréchet–Urysohn products with an $\alpha_3$ factor and a regular countably compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.frechet-urysohn, ~arg1.regular, ~arg1.countably-compact, ~arg2.frechet-urysohn, ~arg2.alpha-3, result.frechet-urysohn]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.frechet
lean_proof: >-
  fun _ _ _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.frechet
---
## Statement

The [product](../operators/product.md) of two
[Fréchet–Urysohn](../properties/frechet-urysohn.md) spaces is
Fréchet–Urysohn if one factor is [regular](../properties/regular.md) and
[countably compact](../properties/countably-compact.md)
and the other has [$\alpha_3$](../properties/alpha-3.md).

## Proof

Let $X$ be the regular countably compact factor.
For a point $x$ in an open set $U$ of $X$, choose a
closed neighbourhood $V$ of $x$ inside $U$. Every sequence in $V$
has a cluster point there by countable compactness. Use the constant
sequence $V_n=V$ in the
[$\alpha_3$ product criterion](product-alpha-3-frechet-clustering.md).
$\blacksquare$
