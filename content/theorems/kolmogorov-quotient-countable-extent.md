---
name: "Countable extent lifts from the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~result.countable-extent, arg1.countable-extent]
status: lean
lean: TopologyByExample.KolmogorovQuotient.countableExtent
---
## Statement

If the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space has [countable extent](../properties/countable-extent.md), then so does the space.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

Let $A\subseteq X$ be uncountable. If $q(A)$ is countable then two points $a\ne b$ of $A$ have the same image, and every neighbourhood of $b$ contains $a$, so $b$ is an accumulation point of $A$. Otherwise $q(A)$ has an accumulation point $y$. For an open neighbourhood $U$ of $s(y)$ the set $q(U)$ is a neighbourhood of $y$, so it contains a point of $q(A)$ other than $y$; its preimage in $A$ lies in $U$ and differs from $s(y)$. $\blacksquare$
