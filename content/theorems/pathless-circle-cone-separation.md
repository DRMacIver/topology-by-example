---
name: Pathless circle cones over compact Hausdorff spaces are T₁ and normal
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~arg1.compact, ~arg1.t2, result.t1]
  - [~arg1.compact, ~arg1.t2, result.normal]
status: lean
lean: TopologyByExample.PathlessCircleCone.separation
lean_proof: "⟨fun _ _ ↦ TopologyByExample.PathlessCircleCone.separation.1, fun _ _ ↦ TopologyByExample.PathlessCircleCone.separation.2⟩"
---
## Statement

If $X$ is [compact](../properties/compact.md) and [Hausdorff](../properties/t2.md), then the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is [T₁](../properties/t1.md) and [normal](../properties/normal.md).

## Proof

Because $X$ and $P$ are compact Hausdorff, the product $X \times P$ is compact Hausdorff and hence normal. Collapsing the closed subset $X \times \{p_0\}$ to a point is a closed quotient map, which preserves the T₁ and normal properties. $\blacksquare$
