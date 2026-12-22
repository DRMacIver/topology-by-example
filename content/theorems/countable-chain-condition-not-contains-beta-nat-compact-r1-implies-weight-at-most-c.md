---
name: Compact ccc R₁ spaces with no copy of βℕ have weight at most the continuum
kind: implication
hypotheses: [countable-chain-condition, ~contains-beta-nat, compact, r1]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.QuotientImplications.weightAtMostContinuum_of_compact_not_containsBetaNat
---
## Statement

Every [compact](../properties/compact.md) [R₁](../properties/r1.md) space with the [countable chain condition](../properties/countable-chain-condition.md) that [contains no copy of $\beta\mathbb N$](../properties/contains-beta-nat.md) has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [satisfies the countable chain condition](kolmogorov-quotient-countable-chain-condition.md) and [is compact](kolmogorov-quotient-compact.md).

Since $X$ contains no copy of $\beta\mathbb N$, [neither does $X_0$](kolmogorov-quotient-contains-beta-nat.md). The bound [holds for compact Hausdorff spaces of this kind](compact-t2-ccc-not-contains-beta-nat-implies-weight-at-most-c.md), so for $X_0$. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-weight-at-most-c.md). $\blacksquare$
