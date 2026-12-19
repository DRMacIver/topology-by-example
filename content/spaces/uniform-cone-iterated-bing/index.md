---
name: Uniform-height cone over the iterated Bing space
construction:
  operator: uniform-cone
  args: [iterated-bing]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformCone TopologyByExample.IteratedBing.Space
  module: TopologyByExample.Spaces.IteratedBing
forms:
  subject: the uniform-height cone over the iterated Bing space
---
## Definition

Take the [uniform-height cone](../../operators/uniform-cone.md)
over the [iterated Bing space](../iterated-bing/index.md).

## Description

This [path connected](../../theorems/uniform-cone-path-connected.md)
space inherits [perfect normality](../../theorems/uniform-cone-perfectly-normal.md)
and the [countable chain condition](../../theorems/uniform-cone-countable-chain-condition.md)
from its base. It also inherits a
[closed discrete set of cardinality $\mathfrak c$](../../theorems/uniform-cone-closed-discrete-continuum.md).
Hence it [fails to have countable extent](../../theorems/closed-discrete-continuum-implies-not-countable-extent.md)
and so [fails to be collectionwise Hausdorff](../../theorems/collectionwise-hausdorff-countable-chain-condition-implies-countable-extent.md).
This rules out [collectionwise normality](../../theorems/collectionwise-normal-implies-collectionwise-hausdorff.md)
and therefore [strong collectionwise normality](../../theorems/strongly-collectionwise-normal-implies-collectionwise-normal.md).
