---
name: 'The edge count and countable extent'
order: 17
when: [selective]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.extent_iff
---
## Statement

Suppose $K$ is selective. Then $X$ has
[countable extent](../../../properties/countable-extent.md) if
and only if $E$ is countable.

## Proof

*Countably many edges give countable extent.* A closed discrete
set meets the [old subspace](tails.md) in a closed discrete
subset there, hence [countably](../../isolated-twin-deletions/values/countable-extent.md).
Only countably many vertices remain.

*Countable extent bounds the edges.* At each fixed level the
vertices form a [closed](bounded.md) discrete set. This counts
the edges level by level. $\blacksquare$
