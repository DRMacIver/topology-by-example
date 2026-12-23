---
name: Countably infinite
aliases: ['Cardinality $\aleph_0$']
role: secondary
cross_ids:
  pi-base: P000181
lean: Cardinal.mk X = Cardinal.aleph0
lean_invariant: TopologyByExample.Homeomorph.cardinalityAleph0_iff
forms:
  adjective: countably infinite
  predicate: is countably infinite
  negation: is not countably infinite
  plural: are countably infinite
  plural_negation: are not countably infinite
---
## Definition

A space $X$ is **countably infinite** if its underlying set has cardinality
$\aleph_0$, the cardinality of $\mathbb{N}$.

## Motivation

Countably infinite spaces are the smallest infinite spaces, and many phenomena that cannot occur in [finite](finite.md) spaces already occur among them. The [discrete natural numbers](../spaces/discrete-naturals/index.md) are not compact, the [rationals](../spaces/rationals/index.md) are metrizable without being discrete, and the [Arens–Fort space](../spaces/arens-fort-space/index.md) is not first countable. All of these spaces share the properties of [countable](../theorems/countably-infinite-implies-countable.md) spaces, such as being separable and Lindelöf.
