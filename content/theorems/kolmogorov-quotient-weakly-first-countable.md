---
name: "Weak first countability lifts from the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~result.weakly-first-countable, arg1.weakly-first-countable]
status: lean
lean: TopologyByExample.KolmogorovQuotient.weaklyFirstCountable
---
## Statement

If the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space is [weakly first countable](../properties/weakly-first-countable.md), then so is the space.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

Let $B(y,n)$ be a weak base of $X_0$ and put $C(x,n)=q^{-1}(B(q(x),n))$. These sets contain $x$ and decrease with $n$. An open set $U$ of $X$ is $q^{-1}(q(U))$ and so contains some $C(x,n)$ for each of its points $x$. Conversely, let $U$ have this property. Each $C(x,n)$ contains the whole fibre of $x$, so $U$ is a union of fibres, and then $q(U)$ contains some $B(y,n)$ for each of its points. Hence $q(U)$ is open and so is $U$. $\blacksquare$
