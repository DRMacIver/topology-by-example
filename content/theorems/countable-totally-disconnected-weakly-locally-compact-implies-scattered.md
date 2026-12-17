---
name: Countable totally disconnected spaces with compact neighbourhoods are scattered
kind: implication
hypotheses: [countable, totally-disconnected, weakly-locally-compact]
conclusion: scattered
status: lean
lean: TopologyByExample.countable_totallyDisconnected_weaklyLocallyCompact_scattered
---
## Statement

Every [countable](../properties/countable.md) [totally disconnected](../properties/totally-disconnected.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space
is [scattered](../properties/scattered.md).

## Proof

First suppose the space is compact. If a nonempty subset has no isolated
points, its closure also has none. Starting with that closure, construct
a decreasing sequence of nonempty closed sets without isolated points.
At each stage the current set has at least two points, so total
disconnectedness gives a partition into two nonempty relatively clopen
sets. Both are closed in the space and neither has isolated points.
Keep a part missing the next point in an enumeration of the space.
The resulting sets have empty intersection, contradicting compactness.

In general, take a point of a nonempty subset $S$ and a compact
neighbourhood $K$ of that point. By the compact case,
$S\cap\operatorname{int} K$ has an isolated point. Since the interior
is open, this point is isolated in $S$ as well. $\blacksquare$
