---
name: Uniform cones with lexicographic height and regularity
kind: transfer
operator: pathless-cone
clauses:
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
status: lean
lean: TopologyByExample.PathlessCone.regularSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.PathlessCone.regularSpace, fun _ ↦ TopologyByExample.PathlessCone.regularSpace_of⟩"
---
## Statement

The [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is [regular](../properties/regular.md) if and only if $X$ is regular.

## Proof

*If $X$ is regular.* Every open neighbourhood of the apex contains a strip $\{z : h(z) < \varepsilon\}$ for some $\varepsilon > 0_K$; choosing $0_K < \delta < \varepsilon$ gives the closed neighbourhood $\{z : h(z) \le \delta\}$ inside it. At a point $(x, t)$ of positive height, intersecting a closed cylinder neighbourhood with $\{z : h(z) \ge \delta\}$ for $0_K < \delta < t$ yields a closed neighbourhood in $C_K(X)$.

*If $C_K(X)$ is regular.* The top-height copy $X \times \{1_K\}$ is homeomorphic to $X$, so $X$ is regular. $\blacksquare$
