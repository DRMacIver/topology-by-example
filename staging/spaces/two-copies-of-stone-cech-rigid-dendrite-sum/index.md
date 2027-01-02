---
name: Two copies of the Stone–Čech compactification of a sum of rigid dendrites
aliases: []
construction:
  operator: sum
  args: [stone-cech-rigid-dendrite-sum, stone-cech-rigid-dendrite-sum]
lean:
  type: TopologyByExample.RigidSumStoneCechDouble
  module: TopologyByExample.Spaces.RigidSumStoneCech
forms:
  subject: two copies of the Stone–Čech compactification of a sum of rigid dendrites
---
## Definition

Let $K$ be the [Stone–Čech compactification of a sum of rigid dendrites](../stone-cech-rigid-dendrite-sum/index.md). The space is the [disjoint sum](../../operators/sum.md) of two copies of $K$.

## Description

The space is compact and Hausdorff, but not metrizable. Since $K$ is rigid, all homeomorphisms [commute](../../theorems/sum-rigid-abelian.md) and are [involutions](../../theorems/sum-rigid-involutions.md). Exchanging the copies above an arbitrary set of indices gives
[uncountably many homeomorphisms](countable-homeomorphism-group.md). The space is [not countable dense homogeneous](countable-dense-homogeneous.md).
