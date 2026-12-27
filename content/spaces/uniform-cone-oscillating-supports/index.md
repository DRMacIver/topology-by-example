---
name: Uniform-height cone over the space of oscillating supports
aliases: []
cross_ids: {}
construction:
  operator: uniform-cone
  args: [oscillating-supports]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OscillatingCone.nontrivial}
lean:
  type: TopologyByExample.OscillatingCone.Space
  module: TopologyByExample.Spaces.OscillatingCone
forms:
  subject: the uniform-height cone over the space of oscillating supports
---
## Definition

Take the [uniform-height cone](../../operators/uniform-cone.md)
over the [space of oscillating supports](../oscillating-supports/index.md).
Each point of the base lies at height one. A neighbourhood of the apex
contains an initial segment of every ray up to some common positive height.

## Description

This [hereditarily Lindelöf](../../theorems/uniform-cone-hereditarily-lindelof.md)
space has the [fixed-point property](fixed-point-property.md).
It is [paracompact](paracompact.md) and [submetacompact](submetacompact.md).
Every [separable subspace](../../theorems/oscillating-cone-separable-subspaces.md)
is a D-space, although the [whole cone](van-douwen-d-space.md) is not.
