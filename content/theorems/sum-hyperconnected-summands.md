---
name: 'If a disjoint sum is hyperconnected, so are both summands'
kind: transfer
operator: sum
clauses:
  - [~result.hyperconnected, arg1.hyperconnected]
  - [~result.hyperconnected, arg2.hyperconnected]
status: lean
lean: TopologyByExample.preirreducibleSpace_of_sum_left
lean_proof: '⟨fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_right (X := X)⟩'
---
## Statement

TODO-BODY
