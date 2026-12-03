---
name: Compact perfectly normal Hausdorff spaces have perfectly normal uniform-height cones
kind: transfer
operator: uniform-cone
clauses:
- [~arg1.compact, ~arg1.t2, ~arg1.perfectly-normal, result.perfectly-normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.UniformCone.perfectlyNormalSpace
lean_proof: fun _ _ _ ↦ TopologyByExample.UniformCone.perfectlyNormalSpace
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a nonempty compact Hausdorff [perfectly normal](../properties/perfectly-normal.md) space is perfectly normal.

## Proof

The product $X \times I$ is compact and [perfectly normal](compact-perfectly-normal-product.md), since both factors are compact, Hausdorff and perfectly normal and $I$ has a countable base. Because $X$ is nonempty, the cylinder collapse $X \times I \to C_u(X)$ sending $(x, 0)$ to the apex and $(x, t)$ to $(x, t)$ for $t > 0$ is a continuous surjection onto the [Hausdorff cone](uniform-cone-t2.md). As a Hausdorff continuous image of a compact perfectly normal space, $C_u(X)$ is [perfectly normal](compact-perfectly-normal-image.md). $\blacksquare$
