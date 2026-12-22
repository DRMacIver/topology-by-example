---
name: "k-omega-1 spaces and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: k-omega-1-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.kOmega_iff
---
## Statement

A space is a [$k_{\omega,1}$-space](../properties/k-omega-1-space.md) if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

Let $(K_n)$ be an increasing compact cover of $X$ which detects closed sets. The images $q(K_n)$ form an increasing compact cover of $X_0$. If $A\subseteq X_0$ has closed trace on each $q(K_n)$ then $q^{-1}(A)$ has closed trace on each $K_n$, so it is closed and so is $A$. For the converse, if $(L_n)$ is such a sequence in $X_0$ then the sets $q^{-1}(L_n)$ are compact, increasing and cover $X$. A set $A\subseteq X$ with closed traces on them is a union of fibres, and $q(A)$ has closed trace on each $L_n$, so $A$ is closed. $\blacksquare$
