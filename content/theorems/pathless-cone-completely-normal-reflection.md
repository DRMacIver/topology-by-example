---
name: Completely normal uniform cones with lexicographic height have completely normal bases
kind: transfer
operator: pathless-cone
clauses:
  - [~result.completely-normal, arg1.completely-normal]
status: lean
lean: TopologyByExample.PathlessCone.completelyNormalSpace_of
lean_proof: "fun _ ↦ TopologyByExample.PathlessCone.completelyNormalSpace_of"
---
## Statement

If the [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is [completely normal](../properties/completely-normal.md), then $X$ is completely normal.

## Proof

The copy $X \times \{1_K\}$ at top height is a closed subspace of $C_K(X)$ homeomorphic to $X$. Because the completely normal property passes to subspaces, $X$ is completely normal. $\blacksquare$
