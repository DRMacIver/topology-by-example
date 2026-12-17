---
name: The Kolmogorov quotient of a space of cardinality c has cardinality at most c
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.cardinality-c, result.cardinality-less-than-c, result.cardinality-c]
status: lean
lean: TopologyByExample.KolmogorovQuotient.card_le_continuum_of_eq_clause
---
## Statement

If $X$ has [cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md), then its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ has either [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) or [cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md).

## Proof

The quotient map $X \to \operatorname{KQ}(X)$ is surjective, so $|\operatorname{KQ}(X)| \le |X| = \mathfrak{c}$. $\blacksquare$
