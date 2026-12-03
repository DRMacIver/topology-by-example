---
name: Uniform-height cones and the Urysohn property
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
status: lean
lean: TopologyByExample.UniformCone.t25Space
lean_proof: "⟨fun _ ↦ TopologyByExample.UniformCone.t25Space, fun _ ↦ TopologyByExample.UniformCone.t25Space_of⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [Urysohn](../properties/urysohn.md) if and only if $X$ is Urysohn.

## Proof

*If $X$ is Urysohn.* The apex and a point $(x, t)$ of positive height are separated by the open strips $\{z : h(z) < t/3\}$ and $\{z : h(z) > 2t/3\}$, whose closures lie in $\{z : h(z) \le t/3\}$ and $\{z : h(z) \ge 2t/3\}$. Two distinct points in $X \times (0, 1]$ have neighbourhoods in the cylinder with disjoint closures; intersecting both with heights above half the smaller height keeps both closures inside the cylinder and disjoint in $C_u(X)$.

*If $C_u(X)$ is Urysohn.* The copy $X \times \{1\}$ is a subspace homeomorphic to $X$, so $X$ is Urysohn. $\blacksquare$
