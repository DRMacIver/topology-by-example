---
name: "Double-power-continuum indiscrete product reflects finitely many orbits for $T_0$ spaces"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~arg1.t0, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
status: lean
lean: TopologyByExample.IndiscreteHomeo.finitelyManyOrbits_of_prod
lean_proof: "fun h0 h1 ↦ let _ := h0; let _ := h1; TopologyByExample.IndiscreteHomeo.finitelyManyOrbits_of_prod (I := TopologyByExample.IndiscreteSuperReal)"
---
## Statement

If $X$ is [$T_0$](../properties/t0.md) and the [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak c}}}$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md), then $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Suppose $X$ is $T_0$. Let $p$ be the natural map from $X\times I_{2^{2^{\mathfrak c}}}$ to $X$. It induces the topology of $X\times I_{2^{2^{\mathfrak c}}}$, so two points there are indistinguishable exactly when they have the same image. Hence every homeomorphism $h$ of $X\times I_{2^{2^{\mathfrak c}}}$ induces a homeomorphism $g$ of $X$ with $g\circ p=p\circ h$.

Let finitely many points $s$ meet every orbit upstairs. Given $x\in X$, choose $a$ over $x$ and a homeomorphism $h$ with $h(s)=a$ for one of these points $s$. Then $g(p(s))=x$, so the finitely many points $p(s)$ meet every orbit of $X$. $\blacksquare$
