---
name: Uniform-height cones over nonempty spaces are not scattered
kind: transfer
operator: uniform-cone
clauses:
  - [~result.scattered]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_not_scattered
lean_proof: "TopologyByExample.CompactHausdorff.uniformCone_not_scattered"
---
## Statement

For every nonempty space $X$, the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is not [scattered](../properties/scattered.md).

## Proof

For any $x_0 \in X$, the ray $\{x_0\} \times (0, 1]$ embeds $(0, 1]$ into $C_u(X)$, which has no isolated points. $\blacksquare$
