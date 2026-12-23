---
name: "A $T_0$ space whose single-point indiscrete blow-up is homogeneous has at most one point"
kind: transfer
operator: single-point-blowup
clauses:
  - [~arg1.t0, ~result.homogeneous, arg1.subsingleton]
status: lean
lean: TopologyByExample.IndiscreteHomeo.subsingleton_of_homogeneous_one
lean_proof: "fun h0 h1 ↦ let _ := h0; let _ := h1; TopologyByExample.IndiscreteHomeo.subsingleton_of_homogeneous_one"
---
## Statement

If $X$ is [$T_0$](../properties/t0.md) and the [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ is [homogeneous](../properties/homogeneous.md), then $X$ has [at most one point](../properties/subsingleton.md).

## Proof

If $X$ is empty there is nothing to prove, so suppose that $X$ is nonempty and $T_0$. Let $p$ be the natural map from $\operatorname{BlowUp}_1(X)$ to $X$. It induces the topology of $\operatorname{BlowUp}_1(X)$, so two points there are indistinguishable exactly when they have the same image. Hence every homeomorphism $h$ of $\operatorname{BlowUp}_1(X)$ induces a homeomorphism $g$ of $X$ with $g\circ p=p\circ h$. A homeomorphism preserves the number of points indistinguishable from a given one, so by homogeneity every point of $X$ has as many points over it as the blown-up point. That point has more than one, and no other point does. So $X$ has no second point. $\blacksquare$
