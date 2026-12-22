---
name: "Strong local homogeneity passes to the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.strongly-locally-homogeneous, result.strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.KolmogorovQuotient.stronglyLocallyHomogeneousSpace
---
## Statement

If a space is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md), then so is its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

A homeomorphism of $X$ preserves indistinguishability, so it induces a homeomorphism of $X_0$ commuting with $q$. Let $W$ be a neighbourhood of $q(x)$ and choose a neighbourhood $U\subseteq q^{-1}(W)$ of $x$ as in the definition. Then $q(U)$ is a neighbourhood of $q(x)$ inside $W$. Two of its points have preimages in $U$, and a homeomorphism supported in $U$ carrying one to the other induces a homeomorphism of $X_0$ supported in $q(U)$. $\blacksquare$
