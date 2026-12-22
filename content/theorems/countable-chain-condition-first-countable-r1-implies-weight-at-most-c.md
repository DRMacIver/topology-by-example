---
name: First-countable ccc R₁ spaces have weight at most the continuum
kind: implication
hypotheses: [countable-chain-condition, first-countable, r1]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.QuotientImplications.weightAtMostContinuum_of_firstCountable_ccc
---
## Statement

Every [first-countable](../properties/first-countable.md) [R₁](../properties/r1.md) space with the [countable chain condition](../properties/countable-chain-condition.md) has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [satisfies the countable chain condition](kolmogorov-quotient-countable-chain-condition.md) and [is first countable](kolmogorov-quotient-first-countable.md).

The space $X_0$ [has at most $\mathfrak c$ points](first-countable-ccc-hausdorff-cardinality.md), and a first-countable space of that size [has weight at most $\mathfrak c$](first-countable-cardinality-at-most-c-implies-weight-at-most-c.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-weight-at-most-c.md). $\blacksquare$
