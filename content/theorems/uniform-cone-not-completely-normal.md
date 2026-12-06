---
name: Uniform-height cones over non-perfectly-normal spaces are not completely normal
kind: transfer
operator: uniform-cone
clauses:
  - [arg1.perfectly-normal, ~result.completely-normal]
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_not_completelyNormal_of_not_perfectlyNormal
lean_proof: "fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_completelyNormal_of_not_perfectlyNormal hnp hq"
---
## Statement

If $X$ is not [perfectly normal](../properties/perfectly-normal.md), then the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is not [completely normal](../properties/completely-normal.md).

## Proof

The product $X \times [\tfrac{1}{2}, 1]$ embeds into $C_u(X)$, and since $[\tfrac{1}{2}, 1]$ contains a nontrivial convergent sequence while $X$ is not perfectly normal, Katětov's theorem implies that $X \times [\tfrac{1}{2}, 1]$ is not completely normal. $\blacksquare$
