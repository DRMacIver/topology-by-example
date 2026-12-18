---
name: Finite lower Vietoris hyperspaces preserve countability
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.countable, result.countable]
status: lean
lean: instance
lean_proof: 'fun h ↦ by let := h; infer_instance'
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of a countable space is countable.

## Proof

A countable set has only countably many finite subsets. $\blacksquare$
