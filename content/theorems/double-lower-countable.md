---
name: Countability of double lower Vietoris extensions
kind: transfer
operator: double-lower
clauses:
  - [~arg1.countable, result.countable]
status: lean
lean: instance
lean_proof: 'fun h ↦ by let := h; infer_instance'
---
## Statement

The [double lower Vietoris extension](../operators/double-lower.md)
of a countable space is countable.

## Proof

A countable set has countably many finite subsets at most. Each
sheet has three points for each nonempty finite subset. The two
sheets and the base are thus all countable. $\blacksquare$
