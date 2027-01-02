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

The space is a sum of two [compact](../stone-cech-rigid-dendrite-sum/compact.md) [Hausdorff](../stone-cech-rigid-dendrite-sum/t2.md) spaces, so it is compact and Hausdorff. It is not metrizable, because its subspace $K$ is [not metrizable](../stone-cech-rigid-dendrite-sum/metrizable.md). Since $K$ is [rigid](../stone-cech-rigid-dendrite-sum/rigid.md), all homeomorphisms [commute](../../theorems/sum-rigid-abelian.md) and are [involutions](../../theorems/sum-rigid-involutions.md). Exchanging the copies above an arbitrary set of indices gives
[uncountably many homeomorphisms](countable-homeomorphism-group.md). The space is [not countable dense homogeneous](countable-dense-homogeneous.md).
