---
name: Closed sets of a Kolmogorov quotient are countable intersections of open sets iff this holds in the space
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: gdelta-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.gdeltaSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ is a [$G_\delta$ space](../properties/gdelta-space.md) if and only if $X$ is.

## Proof

Let $q \colon X \to \operatorname{KQ}(X)$ be the quotient map. Then $U = q^{-1}(q(U))$ for every open $U \subseteq X$, and $q$ is open.

*If $X$ is a $G_\delta$ space.* Let $C \subseteq \operatorname{KQ}(X)$ be closed. Then $q^{-1}(C) = \bigcap_n U_n$ with $U_n$ open. Since $q^{-1}(q(U_n)) = U_n$, the open sets $q(U_n)$ satisfy
$$q^{-1}\Bigl(\bigcap_n q(U_n)\Bigr) = \bigcap_n U_n = q^{-1}(C),$$
and so $C = \bigcap_n q(U_n)$ as $q$ is surjective.

*If $\operatorname{KQ}(X)$ is a $G_\delta$ space.* A closed $C \subseteq X$ satisfies $C = q^{-1}(q(C))$, and $q(C)$ is closed. Hence $q(C) = \bigcap_n V_n$ with $V_n$ open, and $C = \bigcap_n q^{-1}(V_n)$. $\blacksquare$
