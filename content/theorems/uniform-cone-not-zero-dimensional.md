---
name: Uniform-height cones over nonempty spaces are not zero-dimensional
kind: transfer
operator: uniform-cone
clauses:
  - [~result.zero-dimensional]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_not_zeroDimensional
lean_proof: "TopologyByExample.CompactHausdorff.uniformCone_not_zeroDimensional"
---
## Statement

For every nonempty space $X$, the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is not [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Since $C_u(X)$ is connected and has at least two points whenever $X$ is nonempty, it cannot admit a nontrivial clopen separation of two points and hence is not zero-dimensional. $\blacksquare$
