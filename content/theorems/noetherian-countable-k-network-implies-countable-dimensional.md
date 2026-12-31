---
name: Noetherian spaces with a countable $k$-network are countable-dimensional
kind: implication
hypotheses: [noetherian, countable-k-network]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.countableDimensional_of_noetherian_of_countableKNetwork
---
## Statement

Every [Noetherian](../properties/noetherian.md) space with a [countable $k$-network](../properties/countable-k-network.md) is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

As in the [Markov Rothberger theorem](noetherian-countable-k-network-implies-markov-rothberger.md), the Kolmogorov quotient $X_0$ is countable. Every [countable space is countable-dimensional](countable-implies-countable-dimensional.md), and [countable-dimensionality passes back from $X_0$ to $X$](kolmogorov-quotient-countable-dimensional.md) because the quotient map $X \to X_0$ identifies only topologically indistinguishable points. $\blacksquare$
