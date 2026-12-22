---
name: Strongly Choquet Rothberger ccc R₁ spaces have countable π-weight
kind: implication
hypotheses: [countable-chain-condition, rothberger, strongly-choquet, r1]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.QuotientImplications.countablePiWeight_of_rothberger_choquet
---
## Statement

Every [strongly Choquet](../properties/strongly-choquet.md) [Rothberger](../properties/rothberger.md) [R₁](../properties/r1.md) space with the [countable chain condition](../properties/countable-chain-condition.md) has [countable π-weight](../properties/countable-pi-weight.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [satisfies the countable chain condition](kolmogorov-quotient-countable-chain-condition.md), [is Rothberger](kolmogorov-quotient-rothberger.md) and [is strongly Choquet](kolmogorov-quotient-strongly-choquet.md).

A Hausdorff space is [semi-Hausdorff](t2-implies-semi-hausdorff.md), and a strongly Choquet Rothberger semi-Hausdorff space with the countable chain condition [has countable π-weight](choquet-rothberger-semi-hausdorff-ccc-pi-weight.md). So $X_0$ has countable π-weight. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-countable-pi-weight.md). $\blacksquare$
