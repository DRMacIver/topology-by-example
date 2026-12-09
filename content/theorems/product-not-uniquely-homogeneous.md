---
name: Products reflect unique homogeneity from homogeneous factors
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg1.homogeneous
  - ~result.uniquely-homogeneous
  - arg1.uniquely-homogeneous
- - ~arg2.homogeneous
  - ~result.uniquely-homogeneous
  - arg2.uniquely-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_left
lean_proof: ⟨fun hh hr ↦ Classical.byContradiction fun hnu ↦ by let _ := hh; exact
  TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_left (Y := Y) hnu hr,
  fun hh hr ↦ Classical.byContradiction fun hnu ↦ by let _ := hh; exact TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_right
  (X := X) hnu hr⟩
---
## Statement

If a [product](../operators/product.md) of nonempty spaces is [uniquely homogeneous](../properties/uniquely-homogeneous.md), then every [homogeneous](../properties/homogeneous.md) factor is uniquely homogeneous.

## Proof

If a homogeneous factor fails unique homogeneity, it admits a nontrivial autohomeomorphism fixing a point, which lifts to a nontrivial autohomeomorphism of the product fixing a point. $\blacksquare$
