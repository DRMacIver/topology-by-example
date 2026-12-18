---
name: The Kolmogorov quotient of a space of cardinality at most 2^c has cardinality at most 2^c
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.KolmogorovQuotient.card_le_two_pow_continuum_of
---
## Statement

If $|X| \le 2^{\mathfrak{c}}$, then $|\operatorname{KQ}(X)| \le 2^{\mathfrak{c}}$.

## Proof

Since $q : X \to \operatorname{KQ}(X)$ is surjective, $|\operatorname{KQ}(X)| \le |X| \le 2^{\mathfrak{c}}$. $\blacksquare$
