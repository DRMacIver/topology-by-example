---
name: A product has a generic point iff both factors do
kind: transfer
operator: product
rule: iff-all
property: has-generic-point
status: lean
lean: TopologyByExample.HasGenericPoint.prod_iff
---
## Statement

A product has a generic point iff both factors do.

## Proof

Write $a\leadsto b$ if $b\in\overline{\{a\}}$. In a product this relation
holds exactly when it holds in each coordinate, by the neighbourhood base
of open rectangles. A generic point stands in this relation to every point.
Thus a pair of generic points gives a generic point of the product, and the
coordinates of any generic point in the product are generic in their factors. $\blacksquare$
