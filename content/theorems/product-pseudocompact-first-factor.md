---
name: 'If a product is pseudocompact and its second factor is nonempty, its first factor is pseudocompact'
kind: transfer
operator: product
clauses:
  - [~result.pseudocompact, arg1.pseudocompact]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.pseudocompactSpace_of_prod_left
lean_proof: 'fun _ ↦ TopologyByExample.pseudocompactSpace_of_prod_left (Y := Y)'
---
## Statement

TODO-BODY
