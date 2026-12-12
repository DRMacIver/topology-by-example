---
name: One-point compactification preserves countable $\pi$-weight
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countable-pi-weight, result.countable-pi-weight]
status: lean
lean: TopologyByExample.CountablePiWeight.opc
---
## Statement

One-point compactification preserves countable $\pi$-weight.

## Proof

A $\pi$-base of the original open subspace refines all open sets meeting
that subspace. If the new point is isolated, add its singleton. $\blacksquare$
