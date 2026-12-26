---
name: A nonempty product is of pointwise countable type iff both factors are
kind: transfer
operator: product
rule: iff-all
property: pointwise-countable-type
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.PointwiseCountableType.prod
status: lean
lean: TopologyByExample.PointwiseCountableType.prod_iff
---
## Statement

If $X$ and $Y$ are [of pointwise countable type](../properties/pointwise-countable-type.md), then $X\times Y$ is of pointwise countable type.
If both factors are nonempty, the converse holds as well.

## Proof

*From the factors to the product.* At a point $(x,y)$, choose compact
sets of countable character containing $x$ and $y$ in their respective factors.
Their product is compact, contains $(x,y)$ and has countable character
by the [product theorem for compact sets](compact-countable-character-product-lemma.md).

*From the product to the factors.* The projections are continuous and
open, and are onto when both factors are nonempty.
Apply the [open map theorem](pointwise-countable-type-open-images.md). $\blacksquare$
