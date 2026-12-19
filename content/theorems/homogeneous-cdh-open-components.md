---
name: Open components in homogeneous countable dense homogeneous spaces
kind: implication
hypotheses: [second-countable, homogeneous, countable-dense-homogeneous, ~totally-disconnected]
conclusion: open-components
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_cdh_openComponents
---
## Statement

A [second-countable](../properties/second-countable.md)
[homogeneous](../properties/homogeneous.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space has [open components](../properties/open-components.md) unless it is
[totally disconnected](../properties/totally-disconnected.md).

## Proof

Suppose some component contains two distinct points. By homogeneity
each component is a homeomorphic image of this one, so each contains
at least two points. The [component theorem](cdh-nontrivial-components.md)
makes every such component clopen. $\blacksquare$
