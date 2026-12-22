---
name: An uncountable space with a countable dispersion set has cardinality <= 2^c iff its Kolmogorov quotient does
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.has-countable-dispersion-set, arg1.countable, ~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~arg1.has-countable-dispersion-set, arg1.countable, ~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.KolmogorovQuotient.card_le_two_pow_continuum_iff_of_hasCountableDispersionSet_clause
---
## Statement

If $X$ is uncountable and [has a countable dispersion set](../properties/has-countable-dispersion-set.md), then $\operatorname{KQ}(X)$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

The quotient map is injective on the complement of a countable dispersion set $D$, and since $X$ is uncountable we have $|X \setminus D| = |X|$, so $|\operatorname{KQ}(X)| = |X|$. $\blacksquare$
