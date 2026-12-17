---
name: The Kolmogorov quotient of a space of cardinality less than c has cardinality less than c
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.cardinality-less-than-c, result.cardinality-less-than-c]
status: lean
lean: TopologyByExample.KolmogorovQuotient.card_lt_continuum_of
---
## Statement

If $|X| < \mathfrak{c}$, then $|\operatorname{KQ}(X)| < \mathfrak{c}$.

## Proof

Since $q : X \to \operatorname{KQ}(X)$ is surjective, $|\operatorname{KQ}(X)| \le |X| < \mathfrak{c}$. $\blacksquare$
