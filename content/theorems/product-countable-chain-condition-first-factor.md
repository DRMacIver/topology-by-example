---
name: 'If a product satisfies the countable chain condition and its second factor is nonempty, its first factor satisfies it'
kind: transfer
operator: product
clauses:
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.ccc_of_ccc_prod_left
---
## Statement

TODO-BODY
