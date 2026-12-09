---
name: Product of a discrete space with a strongly locally homogeneous space is strongly
  locally homogeneous
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - ~arg2.strongly-locally-homogeneous
  - result.strongly-locally-homogeneous
- - ~arg1.strongly-locally-homogeneous
  - ~arg2.discrete
  - result.strongly-locally-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.prod_slh_of_discrete_left
lean_proof: ⟨fun hd hs ↦ by let _ := hd; let _ := hs; exact TopologyByExample.HomeoGroups.prod_slh_of_discrete_left,
  fun hs hd ↦ by let _ := hs; let _ := hd; exact TopologyByExample.HomeoGroups.prod_slh_of_discrete_right⟩
---
## Statement

The [product](../operators/product.md) of a [discrete](../properties/discrete.md) space and a [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) space is strongly locally homogeneous.

## Proof

Each fibre over a discrete factor is clopen, so locally supported autohomeomorphisms of the other factor extend by the identity on all other fibres. $\blacksquare$
