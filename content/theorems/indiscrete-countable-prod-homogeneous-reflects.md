---
name: "Countable indiscrete product reflects homogeneity for $T_0$ spaces"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [~arg1.t0, ~result.homogeneous, arg1.homogeneous]
status: lean
lean: TopologyByExample.IndiscreteHomeo.homogeneous_of_prod
lean_proof: "fun h0 h1 ↦ let _ := h0; let _ := h1; TopologyByExample.IndiscreteHomeo.homogeneous_of_prod (I := TopologyByExample.IndiscreteNat)"
---
## Statement

If $X$ is [$T_0$](../properties/t0.md) and the [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$ is [homogeneous](../properties/homogeneous.md), then $X$ is [homogeneous](../properties/homogeneous.md).

## Proof

Suppose $X$ is $T_0$. Let $p$ be the natural map from $X\times I_{\aleph_0}$ to $X$. It induces the topology of $X\times I_{\aleph_0}$, so two points there are indistinguishable exactly when they have the same image. Hence every homeomorphism $h$ of $X\times I_{\aleph_0}$ induces a homeomorphism $g$ of $X$ with $g\circ p=p\circ h$.

Given $x,y\in X$, choose points over them and a homeomorphism $h$ taking the first to the second. Then $g(x)=y$. $\blacksquare$
