---
name: Disjoint union of two tori
aliases: ['$T^2 \sqcup T^2$']
construction:
  operator: sum
  args: [torus, torus]
lean:
  type: (Circle × Circle) ⊕ (Circle × Circle)
  module: TopologyByExample.Spaces.SmallPropertySetWitnesses
forms:
  subject: the disjoint union of two tori
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) $T^2 \sqcup T^2$ of two copies of the [torus](../torus/index.md).

## Description

It is a disconnected compact $2$-dimensional [topological manifold](topological-manifold.md) that has no countable dispersion set because each torus component remains connected after removing any countable subset.
