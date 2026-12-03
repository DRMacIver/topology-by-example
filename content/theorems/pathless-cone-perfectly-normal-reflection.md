---
name: Perfectly normal uniform cones with lexicographic height have perfectly normal bases
kind: transfer
operator: pathless-cone
clauses:
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.PathlessCone.perfectlyNormalSpace_of
lean_proof: "fun _ ↦ TopologyByExample.PathlessCone.perfectlyNormalSpace_of"
---
## Statement

If the [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is [perfectly normal](../properties/perfectly-normal.md), then $X$ is perfectly normal.

## Proof

The copy $X \times \{1_K\}$ at top height is a closed subspace of $C_K(X)$ homeomorphic to $X$. Because the perfectly normal property passes to subspaces, $X$ is perfectly normal. $\blacksquare$
