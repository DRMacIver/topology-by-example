---
name: Products of Artinian spaces
kind: transfer
operator: product
rule: iff-all
property: artinian
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.ArtinianSpace.prod
status: lean
lean: TopologyByExample.ArtinianSpace.prod_iff
---
## Statement

A [product](../operators/product.md) $X\times Y$ of two nonempty spaces
is [Artinian](../properties/artinian.md) if and only if both factors are.

## Proof

Use the [well-quasi-order characterisation](artinian-well-quasi-order.md).
Suppose both factors are Artinian and take a sequence $(x_i,y_i)$.
Colour each pair $i<j$ according as $x_i\preceq x_j$ or not. By the
infinite Ramsey theorem there is an infinite set of indices on which the
colour is constant. The well-quasi-order on $X$ rules out the second
colour. Among these indices choose $i<j$ with $y_i\preceq y_j$.
Since specialisation in the product is coordinatewise, this pair works
in the product.

Conversely, each factor embeds in the product by fixing one point in
the other factor. Apply [inheritance by subspaces](subspace-artinian.md).
$\blacksquare$
