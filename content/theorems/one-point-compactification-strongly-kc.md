---
name: Strong KC of a one-point compactification forces a countably compact space to be compact
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countably-compact, ~result.strongly-kc, arg1.compact]
status: lean
lean: TopologyByExample.compact_of_stronglyKC_onePoint
lean_proof: "fun h k ↦ let _ := h; let _ := k; TopologyByExample.compact_of_stronglyKC_onePoint"
---
## Statement

If $X$ is [countably compact](../properties/countably-compact.md) and its
[one-point compactification](../operators/one-point-compactification.md) is
[strongly KC](../properties/strongly-kc.md), then $X$ is [compact](../properties/compact.md).

## Proof

The copy of $X$ is a countably compact subspace of its one-point
compactification. It is therefore closed, so it is a closed subspace
of a compact space. $\blacksquare$
