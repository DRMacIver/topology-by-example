---
name: "Single-point blow-up reflects open orbits for $T_0$ spaces"
kind: transfer
operator: single-point-blowup
clauses:
  - [~arg1.t0, ~result.open-orbits, arg1.open-orbits]
status: lean
lean: TopologyByExample.IndiscreteHomeo.openOrbits_of_one
lean_proof: "fun h0 h1 ↦ let _ := h0; let _ := h1; TopologyByExample.IndiscreteHomeo.openOrbits_of_one"
---
## Statement

If $X$ is [$T_0$](../properties/t0.md) and the [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ has [open homeomorphism orbits](../properties/open-orbits.md), then $X$ has [open homeomorphism orbits](../properties/open-orbits.md).

## Proof

Suppose $X$ is $T_0$. Let $p$ be the natural map from $\operatorname{BlowUp}_1(X)$ to $X$. It induces the topology of $\operatorname{BlowUp}_1(X)$, so two points there are indistinguishable exactly when they have the same image. Hence every homeomorphism $h$ of $\operatorname{BlowUp}_1(X)$ induces a homeomorphism $g$ of $X$ with $g\circ p=p\circ h$.

Take $z$ in the orbit of $x$ and a point $a$ with $p(a)=z$. The orbit of $a$ is open, and its image under the open map $p$ is an open neighbourhood of $z$. It lies in the orbit of $z$, which is that of $x$. $\blacksquare$
