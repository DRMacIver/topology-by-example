---
name: 'If a disjoint sum is ultraconnected, so are both summands'
kind: transfer
operator: sum
clauses:
  - [~result.ultraconnected, arg1.ultraconnected]
  - [~result.ultraconnected, arg2.ultraconnected]
status: lean
lean: TopologyByExample.ultraconnectedSpace_of_sum_left
lean_proof: '⟨fun _ ↦ TopologyByExample.ultraconnectedSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.ultraconnectedSpace_of_sum_right (X := X)⟩'
---
## Statement

TODO-BODY
