---
name: Discrete spaces of cardinality at least the continuum have a closed discrete subset of size continuum
kind: implication
hypotheses: [discrete, ~cardinality-less-than-c]
conclusion: closed-discrete-continuum
status: lean
lean: TopologyByExample.SmallPropertySets.closedDiscreteContinuum_of_discrete_not_lt_continuum
---
## Statement

Every [discrete](../properties/discrete.md) space that does not have [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) contains a [closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md).

## Proof

The entire space $X$ is closed and discrete and satisfies $|X| \ge \mathfrak{c}$. $\blacksquare$
