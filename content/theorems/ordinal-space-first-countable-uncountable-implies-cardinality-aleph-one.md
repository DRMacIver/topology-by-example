---
name: 'Uncountable first countable ordinal spaces have cardinality $\aleph_1$'
kind: implication
hypotheses: [ordinal-space, first-countable, ~countable]
conclusion: cardinality-aleph-one
status: lean
lean: TopologyByExample.OrdinalTopologySpace.cardinality_aleph_one
---
## Statement

An uncountable, [first countable](../properties/first-countable.md) [ordinal space](../properties/ordinal-space.md) has
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).

## Proof

Let $X$ be the space, with a well order that gives its topology. Every initial segment
$[0, x] = \{y : y \le x\}$ [is countable](ordinal-space-first-countable-implies-locally-countable.md).

Suppose now that $X$ is uncountable. Of two well orders, one is isomorphic to an initial segment of the
other. Every proper initial segment of $X$ and of $\omega_1$ is countable, while $X$ and $\omega_1$ are
uncountable. So $X$ is isomorphic to $\omega_1$ as an ordered set, and $X$ is homeomorphic to the
[first uncountable ordinal](../spaces/omega-one/index.md). In particular $|X| = \aleph_1$. $\blacksquare$
