---
name: Countable tightness and closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~result.countable-tightness, arg1.countable-tightness]
lean_proof: "fun _ ↦ TopologyByExample.ClosedExtension.tightness_reflect"
status: lean
lean: TopologyByExample.ClosedExtension.tightness_reflect
---
## Statement

If the [closed extension](../operators/closed-extension.md) $X^+$ has [countable tightness](../properties/countable-tightness.md), then $X$ has countable tightness.

## Proof

Countable tightness passes to every subspace, since the subspace closure of a set is the trace of its ambient closure. $\blacksquare$
