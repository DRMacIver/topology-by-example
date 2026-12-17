---
name: The Kolmogorov quotient of an uncountable space with a countable dispersion set is uncountable
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.has-countable-dispersion-set, arg1.countable, ~result.countable]
status: lean
lean: TopologyByExample.KolmogorovQuotient.not_countable_of_hasCountableDispersionSet_clause
---
## Statement

If $X$ is uncountable and [has a countable dispersion set](../properties/has-countable-dispersion-set.md), then its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ is uncountable.

## Proof

Let $D \subseteq X$ be countable with $X \setminus D$ totally disconnected. Any pair of topologically indistinguishable points forms a connected subset, so the quotient map is injective on $X \setminus D$. Since $X$ is uncountable and $D$ is countable, $|X \setminus D| = |X| > \aleph_0$, whence $|\operatorname{KQ}(X)| = |X| > \aleph_0$. $\blacksquare$
