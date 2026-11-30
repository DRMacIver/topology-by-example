---
name: 'If a disjoint sum is ultraconnected, so are both summands'
kind: transfer
operator: sum
clauses:
  - [~result.ultraconnected, arg1.ultraconnected]
  - [~result.ultraconnected, arg2.ultraconnected]
status: lean
lean: TopologyByExample.ultraconnectedSpace_of_sum_left
lean_proof: '⟨fun _ ↦ TopologyByExample.ultraconnectedSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.ultraconnectedSpace_of_sum_right (X := X)⟩'
---
## Statement

If $X \sqcup Y$ is [ultraconnected](../properties/ultraconnected.md), then $X$ and $Y$ are both ultraconnected.

## Proof

If $X$ and $Y$ were both nonempty, $X \sqcup Y$ would be [not ultraconnected](sum-not-ultraconnected.md). So one of them is empty; say $Y$ is empty, and exchange the roles of $X$ and $Y$ otherwise. The empty space $Y$ is ultraconnected, since it has no points. The space $X$ is homeomorphic to $X \sqcup Y$, so it is ultraconnected. $\blacksquare$
