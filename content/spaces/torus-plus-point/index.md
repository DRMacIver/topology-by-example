---
name: Torus with an isolated point
aliases: []
construction:
  operator: sum
  args: [torus, one-point-space]
lean:
  type: (Circle × Circle) ⊕ Unit
  module: TopologyByExample.Spaces.Torus
forms:
  subject: the torus with an isolated point
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) $T^2 \sqcup \{\ast\}$ of the [torus](../torus/index.md) and the [one-point space](../one-point-space/index.md).

## Description

It is a disconnected compact metrizable CW complex with an isolated point and without a countable dispersion set.
