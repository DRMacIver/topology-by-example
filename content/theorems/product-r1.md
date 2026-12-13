---
name: Products of R₁ spaces
kind: transfer
operator: product
rule: iff-all
property: r1
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.r1_prod_iff
---
## Statement

The product of two R₁ spaces is R₁.
If both factors are nonempty, the converse holds.

## Proof

Distinguishable pairs are distinguishable in at least one coordinate,
since open rectangles form a base. Pull back disjoint neighbourhoods
in that factor along the projection.

Conversely, each factor embeds as a subspace by fixing a point in
the other. Points distinguishable in a subspace are distinguishable in the
whole space, so disjoint neighbourhoods restrict to the subspace. $\blacksquare$
