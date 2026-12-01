---
name: The product of two locally arc connected spaces is locally arc connected
kind: transfer
operator: product
rule: all-implies
property: locally-arc-connected
status: lean
lean: instance
---
## Statement

The product of two locally arc connected spaces is locally arc connected.

## Proof

Every neighbourhood in the product contains an open rectangle about its point. In each factor choose a smaller open arc connected neighbourhood. Their product is open and arc connected, by [arc connectedness of binary products](product-arc-connected.md). $\blacksquare$
