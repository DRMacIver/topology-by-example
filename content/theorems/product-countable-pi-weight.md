---
name: Countable $\pi$-weight is preserved by binary products
kind: transfer
operator: product
clauses:
  - [~arg1.countable-pi-weight, ~arg2.countable-pi-weight, result.countable-pi-weight]
status: lean
lean: TopologyByExample.CountablePiWeight.prod
---
## Statement

Countable $\pi$-weight is preserved by binary products.

## Proof

Take products of members of the two countable $\pi$-bases. Every nonempty
open set in the product contains a nonempty open rectangle and hence one of
these products. $\blacksquare$
