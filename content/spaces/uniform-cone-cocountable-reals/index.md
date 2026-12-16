---
name: Uniform-height cone over the cocountable reals
aliases: []
cross_ids: {}
construction:
  operator: uniform-cone
  args: [cocountable-reals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.UniformCone.nontrivial}
lean:
  type: TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)
  module: TopologyByExample.Spaces.RealAndMetric.Bundle13
forms:
  subject: the uniform-height cone over the cocountable reals
---
## Definition

The space is the [uniform-height cone](../../operators/uniform-cone.md) over the [cocountable topology on the real line](../cocountable-reals/index.md).

## Description

The cone is [contractible](../../theorems/uniform-cone-contractible.md) and [its square is a KC space](kc-square.md), but it is [not Hausdorff](t2.md), [not sober](sober.md) and [not semiregular](semiregular.md).
