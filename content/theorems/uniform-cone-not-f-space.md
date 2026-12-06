---
name: Uniform-height cones over nonempty spaces are not F-spaces
kind: transfer
operator: uniform-cone
clauses:
  - [~result.f-space]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_not_fSpace
lean_proof: "TopologyByExample.CompactHausdorff.uniformCone_not_fSpace"
---
## Statement

For every nonempty space $X$, the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is not an [F-space](../properties/f-space.md).

## Proof

The height map $h : C_u(X) \to [0, 1]$ allows pulling back two continuous functions on $[0, 1]$ whose cozero sets are disjoint alternating sequences of open intervals accumulating at $0$, yielding disjoint cozero sets in $C_u(X)$ whose closures both contain the apex $v$. $\blacksquare$
