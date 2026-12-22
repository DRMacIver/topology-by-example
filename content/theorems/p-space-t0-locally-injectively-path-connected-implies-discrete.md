---
name: Locally injectively path connected T₀ P-spaces are discrete
kind: implication
hypotheses: [p-space, t0, locally-injectively-path-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.discrete_of_pSpace_t0_locallyInjectivelyPathConnected
---
## Statement

Every [T₀](../properties/t0.md) [P-space](../properties/p-space.md)
that is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
is [discrete](../properties/discrete.md).

## Proof

Suppose $f$ injects the unit interval continuously into such a space.
For each $t$, some basic neighbourhood of $t$ maps into the intersection
of all open neighbourhoods of $f(t)$. Otherwise, for each member of a
countable local base at $t$ choose an open neighbourhood of $f(t)$ that
misses part of its image. The intersection of the chosen neighbourhoods
is open by the P-space property, yet its preimage contains no basic
neighbourhood of $t$.

Choose one such basic set for each $t$ from a fixed countable base of
the interval. If $s$ and $t$ choose the same set then $f(s)$ and $f(t)$
belong to every open neighbourhood of one another. By T₀ and injectivity,
$s=t$. This embeds an uncountable set into a countable one.

Thus every injectively path connected neighbourhood is a singleton.
Each point has such an open neighbourhood. $\blacksquare$
