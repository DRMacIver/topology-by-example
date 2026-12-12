---
name: A space with countably many continuous self-maps is countable
kind: implication
hypotheses: [countable-endomorphisms]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_countableEndomorphisms
---
## Statement

A space with [countably many continuous self-maps](../properties/countable-endomorphisms.md)
is [countable](../properties/countable.md).

## Proof

Each point determines a distinct constant self-map, and constant maps are
continuous. $\blacksquare$
