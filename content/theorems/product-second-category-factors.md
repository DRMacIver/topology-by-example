---
name: 'If a product is of second category, so are both factors'
kind: transfer
operator: product
clauses:
  - [~result.second-category, arg1.second-category]
  - [~result.second-category, arg2.second-category]
status: lean
lean: TopologyByExample.not_isMeagre_univ_of_prod_left
lean_proof: '⟨TopologyByExample.not_isMeagre_univ_of_prod_left, TopologyByExample.not_isMeagre_univ_of_prod_right⟩'
---
## Statement

TODO-BODY
