---
name: 'If a disjoint sum is hyperconnected, so are both summands'
kind: transfer
operator: sum
clauses:
  - [~result.hyperconnected, arg1.hyperconnected]
  - [~result.hyperconnected, arg2.hyperconnected]
status: lean
lean: TopologyByExample.preirreducibleSpace_of_sum_left
lean_proof: '⟨fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_right (X := X)⟩'
---
## Statement

If $X \sqcup Y$ is [hyperconnected](../properties/hyperconnected.md), then $X$ and $Y$ are both hyperconnected.

## Proof

If $X$ and $Y$ were both nonempty, $X \sqcup Y$ would be [not hyperconnected](sum-not-hyperconnected.md). So one of them is empty; say $Y$ is empty, and exchange the roles of $X$ and $Y$ otherwise. The empty space $Y$ is hyperconnected, since it has no nonempty open sets. The space $X$ is homeomorphic to $X \sqcup Y$, so it is hyperconnected. $\blacksquare$
