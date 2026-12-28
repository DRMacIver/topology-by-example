---
name: 'Compact subsets are countable'
order: 16
status: lean
lean: TopologyByExample.IncidentTwins.Graph.compact_countable
---
## Statement

Every compact subset of $X$ is countable.

## Proof

Its intersection with the [closed subspace $K$](tails.md) is
[compact and hence countable there](../../isolated-twin-deletions/results/compact.md).
At each fixed level it meets a [closed set](bounded.md)
of isolated vertices in a compact discrete set, which is finite.
There are only countably many levels. $\blacksquare$
