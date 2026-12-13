---
name: Products of Čech-complete spaces
kind: transfer
operator: product
rule: iff-all
property: cech-complete
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CechCompleteSpace.prod
status: lean
lean: TopologyByExample.CechCompleteSpace.prod_iff
---
## Statement

The product of two Čech-complete spaces is Čech complete. If both factors are nonempty, the converse holds.

## Proof

Use products of the neighbourhoods in the [cover criterion](cech-complete-cover-criterion.md).
An ultrafilter meeting the criterion projects to one satisfying it
in each factor. Convergence of both projections gives convergence in
the product, which is Tychonoff.

Conversely, each factor is a closed subspace by fixing a point in the
other Hausdorff factor. Intersecting the chosen neighbourhoods with a
closed subspace gives the criterion there, since an ultrafilter on the
subspace converging in the whole space has its limit in the subspace. $\blacksquare$
