---
name: Uniform-height cone over Cohen's modified ordinal plank
construction:
  operator: uniform-cone
  args: [cohen-modified-plank]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformCone TopologyByExample.CohenModifiedPlank
  module: TopologyByExample.Theorems.CohenConeNormal
forms:
  subject: the uniform-height cone over Cohen's modified ordinal plank
---
## Definition

Form the [uniform-height cone](../../operators/uniform-cone.md) over
[Cohen's modified ordinal plank](../cohen-modified-plank/index.md).
The positive part carries the product topology and the apex has a
neighbourhood base of strips of constant height.

## Description

The cone is [collectionwise normal](collectionwise-normal.md).
Strong collectionwise normality would
[pass to the base](../../theorems/uniform-cone-strongly-collectionwise-normal-reflection.md),
where [it fails](../cohen-modified-plank/strongly-collectionwise-normal.md).
