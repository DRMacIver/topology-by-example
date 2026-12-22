---
name: "Open homeomorphism orbits pass to the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.open-orbits, result.open-orbits]
status: lean
lean: TopologyByExample.KolmogorovQuotient.openOrbitsSpace
---
## Statement

If a space has [open homeomorphism orbits](../properties/open-orbits.md), then so does its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

A homeomorphism of $X$ preserves indistinguishability, so it induces a homeomorphism of $X_0$ commuting with $q$. Let $b=g(a)$ with $g$ a homeomorphism of $X_0$ and let $q(x)=b$. The image under $q$ of the orbit of $x$ is an open neighbourhood of $b$, and it lies in the orbit of $a$, since each of its points is the image of $b$ under an induced homeomorphism. $\blacksquare$
