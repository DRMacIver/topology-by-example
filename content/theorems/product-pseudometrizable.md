---
name: Products of pseudometrizable spaces
kind: transfer
operator: product
rule: iff-all
property: pseudometrizable
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.pseudoMetrizable_prod_iff
---
## Statement

The product of two pseudometrizable spaces is pseudometrizable.
If both factors are nonempty, the converse holds.

## Proof

Take the maximum of the two coordinate pseudometrics. Its balls
are products of balls of equal radius, which form a product base.

Conversely, each factor embeds as a subspace by fixing a point in
the other. A pseudometric restricts to a compatible pseudometric on any subspace. $\blacksquare$
