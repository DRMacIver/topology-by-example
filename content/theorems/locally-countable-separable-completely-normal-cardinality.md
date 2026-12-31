---
name: Locally countable separable completely normal spaces have at most continuum many points
kind: implication
hypotheses: [locally-countable, separable, completely-normal]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.Independence.size_bound
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[separable](../properties/separable.md)
[completely normal](../properties/completely-normal.md) space has
[cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

If $|X|\leq\aleph_1$ this follows from $\aleph_1\leq\mathfrak c$.
Otherwise [Jones’s bound](locally-countable-jones-bound.md) gives
$|X|<2^{|X|}\leq\mathfrak c$. $\blacksquare$
