---
name: Fixed points with a well-ordered factor
kind: transfer
operator: product
clauses:
  - [~arg1.alexandrov, ~arg1.fixed-point-property, ~arg2.hereditarily-connected, ~arg2.scattered, ~arg2.has-focal-point, result.fixed-point-property]
lean_proof: fun _ _ _ _ _ ↦ TopologyByExample.WellOrderedProduct.fixed
exchange: true
status: lean
lean: TopologyByExample.WellOrderedProduct.fixed
---
## Statement

Suppose $X$ is [Alexandrov](../properties/alexandrov.md) with the
[fixed-point property](../properties/fixed-point-property.md).
If $Y$ is [hereditarily connected](../properties/hereditarily-connected.md)
and [scattered](../properties/scattered.md) with a
[focal point](../properties/has-focal-point.md), then $X\times Y$
has the fixed-point property.

The same holds with the two factors exchanged.

## Proof

Write $x\le x'$ if $x'\in\overline{\{x\}}$. This is a preorder
on $X$, and a [well-order](hereditarily-connected-scattered-well-order.md)
on $Y$ with the focal point as its greatest element.

Take a continuous self-map $(f,g)$ of the product. Both coordinates
preserve the preorder. For each $x$ let $a(x)$ be the least $y$
such that $g(x,y)\le y$. The greatest element is a candidate.
Moreover $g(x,a(x))$ is also a candidate by monotonicity, so
$g(x,a(x))=a(x)$.

If $x\le x'$, every candidate for $x'$ is one for $x$. Thus
$a(x)\le a(x')$. This makes $a$ continuous, since the open sets
are the lower sets. The continuous map $x\mapsto f(x,a(x))$ has
a fixed point $b$. Now $(b,a(b))$ is fixed by $(f,g)$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
