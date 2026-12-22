---
name: "Homogeneity passes to the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.homogeneous, result.homogeneous]
status: lean
lean: TopologyByExample.KolmogorovQuotient.homogeneousSpace
---
## Statement

If a space is [homogeneous](../properties/homogeneous.md), then so is its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

A homeomorphism of $X$ preserves indistinguishability, so it induces a homeomorphism of $X_0$ commuting with $q$. Given two points of $X_0$, take a homeomorphism of $X$ carrying a preimage of one to a preimage of the other and pass to $X_0$. $\blacksquare$
