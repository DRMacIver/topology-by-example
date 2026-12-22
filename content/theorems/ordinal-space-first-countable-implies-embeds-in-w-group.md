---
name: 'First countable ordinal spaces embed in topological $W$-groups'
kind: implication
hypotheses: [ordinal-space, first-countable]
conclusion: embeds-in-w-group
status: lean
lean: TopologyByExample.OrdinalTopologySpace.embedsInWGroup
---
## Statement

A [first countable](../properties/first-countable.md) [ordinal space](../properties/ordinal-space.md) [embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

## Proof

If $X$ is countable, then it is
[second countable](countable-first-countable-implies-second-countable.md). It is also regular and Hausdorff, so it is
[metrizable](regular-t2-second-countable-implies-metrizable.md). [Pseudometrizable spaces embed in topological $W$-groups](pseudometrizable-implies-embeds-in-w-group.md).

Let $X$ be uncountable, with a well order that gives its topology. Every initial segment
$[0, x] = \{y : y \le x\}$ [is countable](ordinal-space-first-countable-implies-locally-countable.md).

Of two well orders, one is isomorphic to an initial segment of the
other. Every proper initial segment of $X$ and of $\omega_1$ is countable, while $X$ and $\omega_1$ are
uncountable. So $X$ is isomorphic to $\omega_1$ as an ordered set, and $X$ is homeomorphic to the
[first uncountable ordinal](../spaces/omega-one/index.md). The space $\omega_1$ [embeds in a topological $W$-group](../spaces/omega-one/embeds-in-w-group.md). $\blacksquare$
