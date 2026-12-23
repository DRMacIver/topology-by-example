---
name: Products with a $d$-space having a focal point preserve the fixed-point property
kind: transfer
operator: product
clauses:
  - [~arg1.fixed-point-property, ~arg2.d-space, ~arg2.has-focal-point, result.fixed-point-property]
lean_proof: fun _ _ _ ↦ TopologyByExample.DSpace.product_fixed
exchange: true
status: lean
lean: TopologyByExample.DSpace.product_fixed
---
## Statement

If $X$ has the [fixed-point property](../properties/fixed-point-property.md)
and $Y$ is a [$d$-space](../properties/d-space.md) with a
[focal point](../properties/has-focal-point.md), then the
[product](../operators/product.md) $X\times Y$ has the fixed-point property.

The same holds with the two factors exchanged.

## Proof

Let $(f,g)$ be a continuous self-map of $X\times Y$. There is a
[continuous choice of fixed points](d-space-focal-point-continuous-fixed-points.md)
$a:X\to Y$ with $g(x,a(x))=a(x)$ for every $x$.
The continuous self-map $x\mapsto f(x,a(x))$ has a fixed point $b$.
Then $(b,a(b))$ is a fixed point of $(f,g)$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
