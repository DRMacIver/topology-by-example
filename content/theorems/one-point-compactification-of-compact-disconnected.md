---
name: One-point compactifications of compact spaces are disconnected
kind: transfer
operator: one-point-compactification
conditions: [arg1.nonempty]
clauses:
  - [~arg1.compact, ~result.connected]
status: lean
lean: TopologyByExample.CoreOnePointTransfers.not_preconnectedSpace_onePoint_of_compact_nonempty
lean_proof: "fun _ ↦ TopologyByExample.CoreOnePointTransfers.not_preconnectedSpace_onePoint_of_compact_nonempty"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a nonempty
[compact](../properties/compact.md) space is not [connected](../properties/connected.md).

## Proof

Let $X$ be compact and nonempty. The set $\{\infty\}$ is open, because its complement $X$ is closed
and compact as a subset of $X$. The set $X$ is open as well. These two nonempty sets are disjoint
and cover the compactification. $\blacksquare$
