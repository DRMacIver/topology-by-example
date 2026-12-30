---
name: A nonempty hyperconnected space with a countable dispersion set has a nonempty countable open set
kind: general
concerns: {properties: [hyperconnected, has-countable-dispersion-set, countable]}
status: lean
lean: TopologyByExample.DispersionHyperconnected.small_open
---
## Statement

A nonempty [hyperconnected](../properties/hyperconnected.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) has a nonempty [countable](../properties/countable.md) open set.

## Proof

Let $D$ be a countable dispersion set. If its complement is dense, the complement is itself hyperconnected, hence connected. Being totally disconnected as well, it has at most one point, so the whole space is countable. Otherwise $D$ contains a nonempty open set. $\blacksquare$
