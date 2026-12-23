---
name: "Countable indiscrete product reflects open orbits for $T_0$ spaces"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [~arg1.t0, ~result.open-orbits, arg1.open-orbits]
status: lean
lean: TopologyByExample.IndiscreteHomeo.openOrbits_of_prod
lean_proof: "fun h0 h1 ↦ let _ := h0; let _ := h1; TopologyByExample.IndiscreteHomeo.openOrbits_of_prod (I := TopologyByExample.IndiscreteNat)"
---
## Statement

If $X$ is [$T_0$](../properties/t0.md) and the [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$ has [open homeomorphism orbits](../properties/open-orbits.md), then $X$ has [open homeomorphism orbits](../properties/open-orbits.md).

## Proof

Suppose $X$ is $T_0$. Let $p$ be the natural map from $X\times I_{\aleph_0}$ to $X$. It induces the topology of $X\times I_{\aleph_0}$, so two points there are indistinguishable exactly when they have the same image. Hence every homeomorphism $h$ of $X\times I_{\aleph_0}$ induces a homeomorphism $g$ of $X$ with $g\circ p=p\circ h$.

Take $z$ in the orbit of $x$ and a point $a$ with $p(a)=z$. The orbit of $a$ is open, and its image under the open map $p$ is an open neighbourhood of $z$. It lies in the orbit of $z$, which is that of $x$. $\blacksquare$
