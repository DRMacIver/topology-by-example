---
name: Uniform-height cones and functional Hausdorffness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
status: lean
lean: TopologyByExample.UniformCone.functionallyHausdorffSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.UniformCone.functionallyHausdorffSpace, fun _ ↦ TopologyByExample.UniformCone.functionallyHausdorffSpace_of⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is functionally Hausdorff.

## Proof

*If $X$ is functionally Hausdorff.* Distinct points at different heights are separated by the continuous height function $h : C_u(X) \to \mathbb{R}$. If $(x, t)$ and $(y, t)$ have the same positive height with $x \ne y$, pick a continuous $\varphi : X \to I$ with $\varphi(x) = 0$ and $\varphi(y) = 1$, and a continuous height cutoff $g : [0, 1] \to I$ with $g(t) = 0$ and $g(s) = 1$ for $s \le t/2$. The function $\max(\varphi(r), g(s))$ on the cylinder extends continuously by $1$ at the apex and takes values $0$ at $(x, t)$ and $1$ at $(y, t)$.

*If $C_u(X)$ is functionally Hausdorff.* Composing separating functions with the continuous injection $X \hookrightarrow C_u(X)$ shows that $X$ is functionally Hausdorff. $\blacksquare$
