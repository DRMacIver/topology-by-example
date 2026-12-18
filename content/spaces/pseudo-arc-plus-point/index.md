---
name: Pseudo-arc with an isolated point
aliases: []
construction:
  operator: sum
  args: [pseudo-arc, one-point-space]
lean:
  type: TopologyByExample.PseudoArcConstruction.Space ⊕ Unit
  module: TopologyByExample.Spaces.PseudoArc
forms:
  subject: the pseudo-arc with an isolated point
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [pseudo-arc](../pseudo-arc/index.md) and the [one-point space](../one-point-space/index.md).

## Description

It is a disconnected compact metrizable space that is neither locally connected nor totally disconnected, and is totally path disconnected because every nondegenerate component is a pseudo-arc.
