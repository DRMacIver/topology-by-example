---
name: Nonempty compact sets of countable character in products
kind: transfer
operator: product
rule: iff-all
property: has-compact-set-of-countable-character
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.prod_iff
---
## Statement

The product $X\times Y$ has a
[nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
if and only if both $X$ and $Y$ do.

## Proof

*From the factors to the product.* The product of two such compact
sets is compact and nonempty. It has countable character by the
[product theorem for compact sets](compact-countable-character-product-lemma.md).

*From the product to the factors.* Apply the
[open map theorem](has-compact-set-of-countable-character-open-images.md)
to each projection. $\blacksquare$
