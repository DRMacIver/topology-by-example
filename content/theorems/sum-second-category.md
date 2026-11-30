---
name: A disjoint sum is of second category iff some summand is
kind: transfer
operator: sum
clauses:
  - [~result.second-category, arg1.second-category, arg2.second-category]
  - [result.second-category, ~arg1.second-category]
  - [result.second-category, ~arg2.second-category]
status: lean
lean: TopologyByExample.not_isMeagre_univ_sum_iff
lean_proof: '⟨fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.1 h, fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.2 (Or.inr h)⟩'
---
## Statement

TODO-BODY
