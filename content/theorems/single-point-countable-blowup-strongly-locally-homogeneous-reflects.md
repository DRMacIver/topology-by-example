---
name: "Countable blow-up reflects strong local homogeneity for $T_0$ spaces"
kind: transfer
operator: single-point-countable-blowup
clauses:
  - [~arg1.t0, ~result.strongly-locally-homogeneous, arg1.strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.IndiscreteHomeo.stronglyLocallyHomogeneous_of_blowUp
lean_proof: "fun h0 h1 ↦ let _ := h0; let _ := h1; TopologyByExample.IndiscreteHomeo.stronglyLocallyHomogeneous_of_blowUp (I := TopologyByExample.IndiscreteNat)"
---
## Statement

If $X$ is [$T_0$](../properties/t0.md) and the [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) $\operatorname{BlowUp}_1^{\aleph_0}(X)$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md), then $X$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Suppose $X$ is $T_0$. Let $p$ be the natural map from $\operatorname{BlowUp}_1^{\aleph_0}(X)$ to $X$. It induces the topology of $\operatorname{BlowUp}_1^{\aleph_0}(X)$, so two points there are indistinguishable exactly when they have the same image. Hence every homeomorphism $h$ of $\operatorname{BlowUp}_1^{\aleph_0}(X)$ induces a homeomorphism $g$ of $X$ with $g\circ p=p\circ h$.

Let $x\in W$ with $W$ open in $X$, and choose $a$ over $x$. There is an open $U\ni a$ inside $p^{-1}(W)$ on which homeomorphisms supported in $U$ act transitively. Here $U=p^{-1}(V)$ for an open $V\subseteq W$ containing $x$. Given $b,c\in V$, take such a homeomorphism $h$ carrying a point over $b$ to a point over $c$. The induced $g$ takes $b$ to $c$, and it fixes every point outside $V$ because $h$ fixes the points over it. $\blacksquare$
