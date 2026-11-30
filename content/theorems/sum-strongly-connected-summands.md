---
name: 'If a disjoint sum is strongly connected, so are both summands'
kind: transfer
operator: sum
clauses:
  - [~result.strongly-connected, arg1.strongly-connected]
  - [~result.strongly-connected, arg2.strongly-connected]
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_sum_left
lean_proof: '⟨fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_right (X := X)⟩'
---
## Statement

If $X \sqcup Y$ is [strongly connected](../properties/strongly-connected.md), then $X$ and $Y$ are both strongly connected.

## Proof

If $X$ and $Y$ were both nonempty, $X \sqcup Y$ would be [not strongly connected](sum-not-strongly-connected.md). So one of them is empty; say $Y$ is empty, and exchange the roles of $X$ and $Y$ otherwise. The empty space $Y$ is strongly connected, since every function on it is constant. The space $X$ is homeomorphic to $X \sqcup Y$, so it is strongly connected. $\blacksquare$
