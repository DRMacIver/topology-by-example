---
name: "Local countability passes to the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.locally-countable, result.locally-countable]
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallyCountableSpace
---
## Statement

If a space is [locally countable](../properties/locally-countable.md), then so is its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

The image under the open map $q$ of a countable neighbourhood of $x$ is a countable neighbourhood of $q(x)$. $\blacksquare$
