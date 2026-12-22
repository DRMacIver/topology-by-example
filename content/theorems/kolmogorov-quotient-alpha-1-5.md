---
name: "The property $\\alpha_{1.5}$ passes to the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.alpha-1-5, result.alpha-1-5]
status: lean
lean: TopologyByExample.KolmogorovQuotient.alphaOneHalf
---
## Statement

If a space is [$\alpha_{1.5}$](../properties/alpha-1-5.md), then so is its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

The property passes to subspaces, and $s$ embeds $X_0$ in $X$. $\blacksquare$
