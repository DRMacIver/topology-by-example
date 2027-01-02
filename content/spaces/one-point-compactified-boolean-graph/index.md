---
name: One-point compactification of a uniquely homogeneous graph over the field with two elements
aliases: []
construction:
  operator: one-point-compactification
  args: [quadratic-graph-characteristic-two-infinite-rows-separable]
lean:
  type: TopologyByExample.SharpGraphs.OnePointGraph
  module: TopologyByExample.Spaces.SharpGraphs.OnePointGraph
forms:
  subject: the one-point compactification of a uniquely homogeneous graph over the field with two elements
---
## Definition

Let $A$ be the [quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over the field with two elements, where $D$ has one element, $L=\mathbb N$ and $J$ is empty. The space is the
[one-point compactification](../../operators/one-point-compactification.md) $A^*=A\cup\{\infty\}$. The set $A$ is open and has its original topology. The open neighbourhoods of $\infty$ are the
complements of closed compact subsets of $A$.

## Description

The space $A$ is [metrizable](../../families/quadratic-transversal-graphs/values/metrizable.md), but [not locally compact](results/homeomorphisms.md). So $A^*$ is [T₁](t1.md), but
[not Hausdorff](../../theorems/one-point-compactification-t2.md). Every homeomorphism of $A^*$ [fixes $\infty$](results/homeomorphisms.md), and the homeomorphisms of $A^*$ correspond to those of $A$. So there
are [two orbits](finitely-many-orbits.md). The homeomorphism group is [uncountable](countable-homeomorphism-group.md), and all its elements are
[involutions](torsion-homeomorphism-group.md). In the compact-open topology composition is [not continuous](compact-open-homeo-group.md).
