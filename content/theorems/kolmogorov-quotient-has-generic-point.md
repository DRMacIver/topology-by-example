---
name: "Generic points and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: has-generic-point
status: lean
lean: TopologyByExample.KolmogorovQuotient.hasGenericPoint_iff
---
## Statement

A space [has a generic point](../properties/has-generic-point.md) if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

A point is generic when it belongs to every nonempty open set. Since the open sets of $X$ and $X_0$ correspond along $q$, the point $x$ is generic in $X$ exactly when $q(x)$ is generic in $X_0$, and $q$ is surjective. $\blacksquare$
