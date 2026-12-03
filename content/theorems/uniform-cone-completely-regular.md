---
name: Uniform-height cones and complete regularity
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
status: lean
lean: TopologyByExample.UniformCone.completelyRegularSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.UniformCone.completelyRegularSpace, fun _ ↦ TopologyByExample.UniformCone.completelyRegularSpace_of⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [completely regular](../properties/completely-regular.md) if and only if $X$ is completely regular.

## Proof

*If $X$ is completely regular.* An open neighbourhood of the apex contains a strip $\{z : h(z) < \varepsilon\}$, separated from the apex by $z \mapsto \min(1, h(z)/\varepsilon)$. For a point $(x, t)$ in an open set $U$, choose a continuous $f : X \times (0, 1] \to I$ vanishing at $(x, t)$ and equal to $1$ outside $U$, and a continuous height cutoff $g : [0, 1] \to I$ vanishing at $t$ and equal to $1$ below $t/2$. Extending $\max(f(r, s), g(s))$ by $1$ at the apex yields a continuous function on $C_u(X)$ vanishing at $(x, t)$ and equal to $1$ outside $U$.

*If $C_u(X)$ is completely regular.* The copy $X \times \{1\}$ is a subspace homeomorphic to $X$, so $X$ is completely regular. $\blacksquare$
