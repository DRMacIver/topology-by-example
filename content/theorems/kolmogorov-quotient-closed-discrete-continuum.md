---
name: "Large closed discrete sets pass to the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.closed-discrete-continuum, result.closed-discrete-continuum]
status: lean
lean: TopologyByExample.KolmogorovQuotient.closedDiscreteContinuum
---
## Statement

If a space has [a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md), then so does its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

Let $D$ be closed and discrete in $X$. A closed set is a union of fibres and a discrete set contains no two indistinguishable points, so $q$ is injective on $D$. Every subset of $D$ is closed in $X$ and $q$ is closed, so $q(D)$ is closed and discrete in $X_0$, of the same cardinality as $D$. $\blacksquare$
