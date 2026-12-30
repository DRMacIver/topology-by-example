---
name: 'A separable completely normal locally countable space with more than $\aleph_1$ points has at most continuum many subsets'
kind: general
concerns: {properties: [locally-countable, separable, completely-normal]}
status: lean
lean: TopologyByExample.Independence.powerset_bound
---
## Statement

Let $X$ be [locally countable](../properties/locally-countable.md),
[separable](../properties/separable.md) and
[completely normal](../properties/completely-normal.md). If $|X|>\aleph_1$,
then $2^{|X|}\leq\mathfrak c$.

## Proof

Take a [discrete subset of full cardinality](locally-countable-large-discrete.md)
and apply [Jones’s lemma](jones-lemma-completely-normal-separable.md)
to that subset. $\blacksquare$
