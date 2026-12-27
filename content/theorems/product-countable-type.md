---
name: A nonempty product is of countable type iff both factors are
kind: transfer
operator: product
rule: iff-all
property: countable-type
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CountableTypeSpace.prod
status: lean
lean: TopologyByExample.CountableTypeSpace.prod_iff
---
## Statement

If $X$ and $Y$ are [of countable type](../properties/countable-type.md), then $X\times Y$ is of countable type.
If both factors are nonempty, the converse holds as well.

## Proof

*From the factors to the product.* Given a compact set, enlarge
its compact projections to compact sets of countable character.
Their product is compact, contains the original set and has countable character
by the [product theorem for compact sets](compact-countable-character-product-lemma.md).

*From the product to the factors.* The projections are continuous and
open, and are onto when both factors are nonempty. Each has a
continuous section obtained by fixing the other coordinate. The image
of a compact set under this section is compact and projects onto that set.
Apply the [open map theorem](countable-type-open-images.md). $\blacksquare$
