---
name: Closed points are isolated in Alexandrov R₀ spaces
kind: implication
hypotheses: [r0, alexandrov, has-closed-point]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.PointStabilizers.isolated_of_closed
---
## Statement

An [Alexandrov](../properties/alexandrov.md) [R₀](../properties/r0.md)
space with a [closed point](../properties/has-closed-point.md)
has an [isolated point](../properties/has-isolated-point.md).

## Proof

In an R₀ space specialisation is symmetric, so a point's least
neighbourhood equals its closure whenever that least neighbourhood
exists. For a closed point in an Alexandrov space this is an open
singleton. $\blacksquare$
