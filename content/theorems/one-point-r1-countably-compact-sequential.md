---
name: 'A countably compact $R_1$ space with sequential one-point compactification is compact'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.sequential, ~arg1.r1, ~arg1.countably-compact, arg1.compact]
status: lean
lean: TopologyByExample.Alpha.compact_of_onePoint_sequential_r1
lean_proof: "fun s r c ↦ @TopologyByExample.Alpha.compact_of_onePoint_sequential_r1 X t s r c"
---
## Statement

If $X$ is [countably compact](../properties/countably-compact.md)
and [$R_1$](../properties/r1.md) and its
[one-point compactification](../operators/one-point-compactification.md)
is [sequential](../properties/sequential.md), then $X$ is
[compact](../properties/compact.md).

## Proof

Apply the [closed countably compact subset criterion](one-point-r1-sequential-closed-countably-compact.md)
with the entire space as the closed subset. $\blacksquare$
