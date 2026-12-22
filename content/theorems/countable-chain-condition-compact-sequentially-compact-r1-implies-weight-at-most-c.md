---
name: Compact sequentially compact ccc R₁ spaces have weight at most the continuum
kind: implication
hypotheses: [countable-chain-condition, compact, sequentially-compact, r1]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.QuotientImplications.weightAtMostContinuum_of_compact_seqCompact
---
## Statement

Every [compact](../properties/compact.md), [sequentially compact](../properties/sequentially-compact.md) [R₁](../properties/r1.md) space with the [countable chain condition](../properties/countable-chain-condition.md) has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [satisfies the countable chain condition](kolmogorov-quotient-countable-chain-condition.md), [is compact](kolmogorov-quotient-compact.md) and [is sequentially compact](kolmogorov-quotient-sequentially-compact.md).

The bound [holds for such Hausdorff spaces](compact-t2-sequentially-compact-ccc-implies-weight-at-most-c.md), so for $X_0$. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-weight-at-most-c.md). $\blacksquare$
