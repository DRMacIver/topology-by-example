---
name: Completely regular uniform cones with lexicographic height have completely regular bases
kind: transfer
operator: pathless-cone
clauses:
  - [~result.completely-regular, arg1.completely-regular]
status: lean
lean: TopologyByExample.PathlessCone.completelyRegularSpace_of
lean_proof: "fun _ ↦ TopologyByExample.PathlessCone.completelyRegularSpace_of"
---
## Statement

If the [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is [completely regular](../properties/completely-regular.md), then $X$ is completely regular.

## Proof

The copy $X \times \{1_K\}$ at top height is a closed subspace of $C_K(X)$ homeomorphic to $X$. Because the completely regular property passes to subspaces, $X$ is completely regular. $\blacksquare$
