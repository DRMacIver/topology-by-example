---
name: "B-spaces and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: b-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.bSpace_iff
---
## Statement

A space is a [$B$-space](../properties/b-space.md) if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

The saturation of a point, the intersection of the open sets containing it, is determined by the open sets, so the saturation of $x$ in $X$ is $q^{-1}$ of the saturation of $q(x)$ in $X_0$, and one is open exactly when the other is. The condition that every open neighbourhood of a point contains an open point saturation around that point therefore transfers along $q$ in both directions. $\blacksquare$
