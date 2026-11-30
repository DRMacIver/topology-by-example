---
name: 'If a disjoint sum is strongly connected, so are both summands'
kind: transfer
operator: sum
clauses:
  - [~result.strongly-connected, arg1.strongly-connected]
  - [~result.strongly-connected, arg2.strongly-connected]
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_sum_left
lean_proof: '⟨fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_right (X := X)⟩'
---
## Statement

TODO-BODY
