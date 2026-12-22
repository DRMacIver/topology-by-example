---
name: Markov Rothberger R₀ spaces are countable-dimensional
kind: implication
hypotheses: [markov-rothberger, r0]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.QuotientImplications.countableDimensional_of_markovRothberger
---
## Statement

Every [Markov Rothberger](../properties/markov-rothberger.md) [R₀](../properties/r0.md) space is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is Markov Rothberger](kolmogorov-quotient-markov-rothberger.md).

A T₁ Markov Rothberger space [is countable](t1-markov-rothberger-implies-countable.md), and countable spaces are [countable-dimensional](countable-implies-countable-dimensional.md). So $X_0$ is countable-dimensional. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-countable-dimensional.md). $\blacksquare$
