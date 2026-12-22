---
name: Adjoining one point above an infinite Artinian space
kind: general
concerns:
  properties: [artinian, t0, finite, ultraconnected, completely-normal,
    extremally-disconnected, has-generic-point, locally-finite, locally-countable,
    countable, compact, coherent]
status: lean
lean: TopologyByExample.ArtinianEnds.End.singleton_upper
---
## Statement

Let $Z$ be an infinite [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md). Add one point whose only neighbourhood
is the whole space, leaving all old open sets open.

The result is Artinian, T₀, compact and ultraconnected, of the same
cardinality as $Z$. It agrees with $Z$ on complete normality and
[coherence](../properties/coherent.md). It is extremally disconnected
exactly when $Z$ has a generic point. It is never locally finite,
and is locally countable exactly when $Z$ is countable.

## Proof

The new point belongs to every nonempty closed set. Its only open
neighbourhood gives compactness and both local size tests. Adding a
single greatest open set preserves well-foundedness of the open sets
and the space remains T₀. Every old point closure acquires a greatest
element in specialisation order, so totality on each point closure
is preserved and reflected. Apply the
[criterion for complete normality](alexandrov-completely-normal-point-closures.md).
Coherence follows in both directions from the
[ordered sum test](ordinal-sum-coherence.md) with a singleton upper
summand.

If $Z$ has a generic point, that point remains generic and all
nonempty open sets are dense. Otherwise $Z$ has disjoint nonempty
open subsets. Indeed, if all nonempty opens met, a minimal nonempty
open set would meet every other in itself, so any point in it would be
generic. The closures of the two disjoint opens both contain the new
point, ruling out extremal disconnectedness. $\blacksquare$
