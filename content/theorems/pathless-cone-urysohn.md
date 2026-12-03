---
name: Uniform cones with lexicographic height and the Urysohn property
kind: transfer
operator: pathless-cone
clauses:
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
status: lean
lean: TopologyByExample.PathlessCone.t25Space
lean_proof: "⟨fun _ ↦ TopologyByExample.PathlessCone.t25Space, fun _ ↦ TopologyByExample.PathlessCone.t25Space_of⟩"
---
## Statement

The [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is [Urysohn](../properties/urysohn.md) if and only if $X$ is Urysohn.

## Proof

*If $X$ is Urysohn.* Because the order on $K$ is dense, any positive height $t > 0_K$ admits $0_K < a < b < t$; the open sets $\{z : h(z) < a\}$ and $\{z : h(z) > b\}$ separate the apex from $(x, t)$ with disjoint closures. Two distinct points in the open cylinder have cylinder neighbourhoods with disjoint closures; intersecting both with heights above some $\delta > 0_K$ smaller than both heights keeps both closures inside the cylinder and disjoint in $C_K(X)$.

*If $C_K(X)$ is Urysohn.* The top-height copy $X \times \{1_K\}$ is homeomorphic to $X$, so $X$ is Urysohn. $\blacksquare$
