---
name: Uniform-height cone over Bing's Example H
aliases: []
cross_ids: {}
construction:
  operator: uniform-cone
  args: [bing-example-h]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.UniformCone.nontrivial}
lean:
  type: TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space
  module: TopologyByExample.Spaces.BingExampleHCone
forms:
  subject: the uniform-height cone over Bing's Example H
---
## Definition

The space is the [uniform-height cone](../../operators/uniform-cone.md) over [Bing's Example H](../bing-example-h/index.md).

## Description

This space is [contractible](../../theorems/uniform-cone-contractible.md), hence simply connected, and [perfectly normal](../../theorems/uniform-cone-perfectly-normal.md), because Bing's Example H is perfectly normal. It is nevertheless [not metacompact](metacompact.md) and [not countably tight](countable-tightness.md), since it contains Bing's Example H as a closed subspace.
