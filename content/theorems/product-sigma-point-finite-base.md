---
name: 'σ-point-finite bases in products'
kind: transfer
operator: product
rule: iff-all
property: sigma-point-finite-base
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.HasSigmaPointFiniteBase.prod
status: lean
lean: TopologyByExample.HasSigmaPointFiniteBase.prod_iff
---
## Statement

A [product](../operators/product.md) of two spaces with
[σ-point-finite bases](../properties/sigma-point-finite-base.md) has a σ-point-finite base.
If both factors are nonempty, the converse holds as well.

## Proof

For each pair of families, one from each base, take all
rectangles with sides from the two families. This gives countably
many families whose union is a base.
A rectangle contains $(x,y)$ exactly when its sides contain
$x$ and $y$ respectively. Each coordinate gives only finitely many
choices in the chosen family, and pairing the choices preserves
this bound.

For the converse, fix a point in either factor. This embeds
the other factor as a [subspace](subspace-basis-multiplicity.md)
of the product. $\blacksquare$
