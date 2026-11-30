---
name: 'If a product satisfies the countable chain condition and its first factor is nonempty, its second factor satisfies it'
kind: transfer
operator: product
clauses:
  - [~result.countable-chain-condition, arg2.countable-chain-condition]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ccc_of_ccc_prod_right
---
## Statement

TODO-BODY
