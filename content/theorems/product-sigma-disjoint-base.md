---
name: 'σ-disjoint bases in products'
kind: transfer
operator: product
rule: iff-all
property: sigma-disjoint-base
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.HasSigmaDisjointBase.prod
status: lean
lean: TopologyByExample.HasSigmaDisjointBase.prod_iff
---
## Statement

A [product](../operators/product.md) of two spaces with
[σ-disjoint bases](../properties/sigma-disjoint-base.md) has a σ-disjoint base.
If both factors are nonempty, the converse holds as well.

## Proof

For each pair of families, one from each base, take all
rectangles with sides from the two families. This gives countably
many families whose union is a base.
A rectangle contains $(x,y)$ exactly when its sides contain
$x$ and $y$ respectively. Each coordinate gives at most one
choice in the chosen family, and pairing the choices preserves
this bound.

For the converse, fix a point in either factor. This embeds
the other factor as a [subspace](subspace-basis-multiplicity.md)
of the product. $\blacksquare$
