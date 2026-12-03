---
name: Hausdorff uniform cones with lexicographic height have Hausdorff bases
kind: transfer
operator: pathless-cone
clauses:
  - [~result.t2, arg1.t2]
status: lean
lean: TopologyByExample.PathlessCone.t2Space_of
lean_proof: "fun _ ↦ TopologyByExample.PathlessCone.t2Space_of"
---
## Statement

If the [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is [Hausdorff](../properties/t2.md), then $X$ is Hausdorff.

## Proof

The copy $X \times \{1_K\}$ at top height is a closed subspace of $C_K(X)$ homeomorphic to $X$. Because the Hausdorff property passes to subspaces, $X$ is Hausdorff. $\blacksquare$
