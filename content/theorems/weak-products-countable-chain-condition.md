---
name: 'The countable chain condition for weak products'
kind: general
concerns: {properties: [countable-chain-condition, separable]}
status: lean
lean: TopologyByExample.WeakProduct.ccc
---
## Statement

A [weak product](weak-products-normality.md) of
[separable](../properties/separable.md) spaces has the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

Every nonempty basic cylinder in the full product meets the weak
product, by using the centre outside the coordinates tested.
Thus the weak product is dense. Extend disjoint nonempty relatively
open sets to open sets in the product. The extensions are still
pairwise disjoint, since a nonempty open intersection would meet
the weak product. The
[countable chain condition in the full product](products-separable-spaces-countable-chain-condition.md)
now applies. $\blacksquare$
