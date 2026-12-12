---
name: The wedge when a summand has no closed point
kind: transfer
operator: wedge
clauses:
  - [arg1.has-closed-point, result.subsingleton]
  - [arg2.has-closed-point, result.subsingleton]
status: lean
lean: TopologyByExample.Factors.wedge_fallback
lean_proof: >-
  ⟨or_iff_not_imp_left.mpr (fun h ↦ TopologyByExample.Factors.wedge_fallback (fun hxy ↦ h hxy.1)),
  or_iff_not_imp_left.mpr (fun h ↦ TopologyByExample.Factors.wedge_fallback (fun hxy ↦ h hxy.2))⟩
---
## Statement

If either summand has no [closed point](../properties/has-closed-point.md), the [closed-point wedge](../operators/wedge.md) has [at most one point](../properties/subsingleton.md).

## Proof

This is the singleton case of the definition. Without closed points in both summands there is no pair of closed basepoints to identify. $\blacksquare$
