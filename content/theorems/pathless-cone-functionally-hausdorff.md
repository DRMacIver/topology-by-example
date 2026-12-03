---
name: Uniform cones with lexicographic height and functional Hausdorffness
kind: transfer
operator: pathless-cone
clauses:
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
status: lean
lean: TopologyByExample.PathlessCone.functionallyHausdorffSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.PathlessCone.functionallyHausdorffSpace, fun _ ↦ TopologyByExample.PathlessCone.functionallyHausdorffSpace_of⟩"
---
## Statement

The [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is functionally Hausdorff.

## Proof

*If $X$ is functionally Hausdorff.* Distinct points at different heights are separated by composing a separating real function on the compact Hausdorff space $K$ with the height map $h$. For $(x, t)$ and $(y, t)$ with $x \ne y$ and $t > 0_K$, choose a continuous $\varphi : X \to I$ with $\varphi(x) = 0$ and $\varphi(y) = 1$, pick $0_K < a < t$, and choose a continuous $g : K \to I$ with $g(t) = 0$ and $g = 1$ on $[0_K, a]$. Extending $\max(\varphi(r), g(s))$ by $1$ at the apex gives a continuous function separating $(x, t)$ from $(y, t)$.

*If $C_K(X)$ is functionally Hausdorff.* Composing separating functions with the continuous injection $X \hookrightarrow C_K(X)$ shows that $X$ is functionally Hausdorff. $\blacksquare$
