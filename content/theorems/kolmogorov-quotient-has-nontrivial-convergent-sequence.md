---
name: "Convergent sequences lift from the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~result.has-nontrivial-convergent-sequence, arg1.has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.KolmogorovQuotient.hasNontrivialConvergentSequence
---
## Statement

If the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space has a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md), then so does the space.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

The embedding $s$ carries an injective convergent sequence of $X_0$ to one of $X$. $\blacksquare$
