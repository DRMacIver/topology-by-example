---
name: A product has a focal point iff both factors do
kind: transfer
operator: product
rule: iff-all
property: has-focal-point
status: lean
lean: TopologyByExample.HasFocalPoint.prod_iff
---
## Statement

A product has a focal point iff both factors do.

## Proof

Write $a\leadsto b$ if $b\in\overline{\{a\}}$. In a product this relation
holds exactly when it holds in each coordinate, by the neighbourhood base
of open rectangles. Every point stands in this relation to a focal point.
Thus a pair of focal points gives a focal point of the product, and the
coordinates of any focal point in the product are focal in their factors. $\blacksquare$
