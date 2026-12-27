---
name: The γ property on products and sums
kind: general
concerns: {properties: [gamma-space]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.prod_iff_sum
---
## Statement

For nonempty spaces $X$ and $Y$, the [product](../operators/product.md)
$X\times Y$ has [the γ property](../properties/gamma-space.md)
if and only if the [sum](../operators/sum.md) $X\sqcup Y$ has it.

## Proof

The two projections followed by the summand inclusions express the sum as
the union of [two continuous images](gamma-space-countable-images.md) of the product.

Conversely, suppose the sum has the property. Its [square has the γ property](gamma-finite-powers.md).
There are retractions of the sum onto $X$ and onto $Y$, each obtained by
sending the other summand to a fixed point. Their product maps the square
onto $X\times Y$. Apply [preservation by continuous images](gamma-space-continuous-images.md). $\blacksquare$
