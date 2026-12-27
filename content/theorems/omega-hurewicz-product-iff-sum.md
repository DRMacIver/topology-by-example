---
name: The Hurewicz property in all finite powers on products and sums
kind: general
concerns: {properties: [omega-hurewicz]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.prod_iff_sum
---
## Statement

For nonempty spaces $X$ and $Y$, the [product](../operators/product.md)
$X\times Y$ has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md)
if and only if the [sum](../operators/sum.md) $X\sqcup Y$ has it.

## Proof

The two projections followed by the summand inclusions express the sum as
the union of [two continuous images](omega-hurewicz-countable-images.md) of the product.

Conversely, suppose the sum has the property. Its square inherits it, since a finite power of the square is a finite power of the sum.
There are retractions of the sum onto $X$ and onto $Y$, each obtained by
sending the other summand to a fixed point. Their product maps the square
onto $X\times Y$. Apply [preservation by continuous images](omega-hurewicz-continuous-images.md). $\blacksquare$
