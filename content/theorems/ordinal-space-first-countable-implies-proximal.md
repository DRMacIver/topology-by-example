---
name: 'First countable ordinal spaces are proximal'
kind: implication
hypotheses: [ordinal-space, first-countable]
conclusion: proximal
status: lean
lean: TopologyByExample.OrdinalTopologySpace.proximal
---
## Statement

A [first countable](../properties/first-countable.md) [ordinal space](../properties/ordinal-space.md) is [proximal](../properties/proximal.md).

## Proof

If $X$ is countable, then it is
[second countable](countable-first-countable-implies-second-countable.md). It is also regular and Hausdorff, so it is
[metrizable](regular-t2-second-countable-implies-metrizable.md). [Pseudometrizable spaces are proximal](pseudometrizable-implies-proximal.md).

Let $X$ be uncountable, with a well order that gives its topology. Every initial segment
$[0, x] = \{y : y \le x\}$ [is countable](ordinal-space-first-countable-implies-locally-countable.md).

Of two well orders, one is isomorphic to an initial segment of the
other. Every proper initial segment of $X$ and of $\omega_1$ is countable, while $X$ and $\omega_1$ are
uncountable. So $X$ is isomorphic to $\omega_1$ as an ordered set, and $X$ is homeomorphic to the
[first uncountable ordinal](../spaces/omega-one/index.md). The space $\omega_1$ is [proximal](../spaces/omega-one/proximal.md). $\blacksquare$
