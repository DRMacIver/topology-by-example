---
name: "C-spaces and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: c-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.cSpace_iff
---
## Statement

A space is a [$C$-space](../properties/c-space.md) if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

The saturation of $x$ in $X$, the intersection of the open sets containing it, is $q^{-1}$ of the saturation of $q(x)$ in $X_0$. Taking interiors commutes with $q^{-1}$. Hence $x$ lies in the interior of the saturation of some point $y$ of an open set $q^{-1}(U)$ exactly when $q(x)$ lies in the interior of the saturation of $q(y)\in U$. $\blacksquare$
