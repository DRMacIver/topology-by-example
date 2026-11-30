---
name: 'If a product is pseudocompact and its first factor is nonempty, its second factor is pseudocompact'
kind: transfer
operator: product
clauses:
  - [~result.pseudocompact, arg2.pseudocompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.pseudocompactSpace_of_prod_right
lean_proof: 'fun _ ↦ TopologyByExample.pseudocompactSpace_of_prod_right (X := X)'
---
## Statement

TODO-BODY
