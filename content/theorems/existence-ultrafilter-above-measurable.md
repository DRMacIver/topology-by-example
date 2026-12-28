---
name: A compact-bounded door P-space from a measurable cardinal
kind: general
concerns:
  properties: [door, t1, hyperconnected, p-space, compact-bounded, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_ultrafilter
---
## Statement

A [hyperconnected](../properties/hyperconnected.md),
[compact-bounded](../properties/compact-bounded.md)
[$T_1$](../properties/t1.md) [door space](../properties/door.md)
which is a [P-space](../properties/p-space.md) and has cardinality
[at least some measurable cardinal](../properties/below-measurable.md)
exists if and only if a measurable cardinal exists.

## Proof

Suppose a measurable cardinal exists. On a set of that cardinality
take a [free countably complete ultrafilter](measurable-cardinal-ultrafilter.md)
$\mathcal F$. Let the open sets be $\varnothing$ and the members of
$\mathcal F$. Upward closure and closure under finite intersections
give a topology.

The ultrafilter contains every singleton complement and, for every
subset, either the subset or its complement. Thus the space is $T_1$
and is a door space. Any two nonempty open sets meet, and the
intersection of any sequence of nonempty open sets is again nonempty
and open by countable completeness. This gives the P-space property.
A singleton in the intersection is a compact set meeting the whole
sequence.

Conversely, the [cardinality requirement](existence-above-measurable.md)
alone implies the existence of a measurable cardinal. $\blacksquare$
