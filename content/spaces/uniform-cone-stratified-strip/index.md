---
name: "Uniform-height cone over the stratified product of the Cantor set and an interval"
construction:
  operator: uniform-cone
  args: [stratified-strip]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone TopologyByExample.StratifiedStrip.Space"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the uniform-height cone over the stratified product of the Cantor set and an interval"
---
## Definition

Let $X$ be the [stratified product of the Cantor set and an interval](../stratified-strip/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$.

## Description

The cone is [functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md) and [semiregular](../../theorems/uniform-cone-semiregular.md) but [not regular](../../theorems/uniform-cone-regular-reflection.md), since $X$ is [functionally Hausdorff](../stratified-strip/functionally-hausdorff.md) and [semiregular](../stratified-strip/semiregular.md) but not regular. Indeed, [regular Lindelöf spaces are normal](../../theorems/regular-lindelof-implies-normal.md), and [completely regular pseudocompact metacompact spaces are compact](../../theorems/completely-regular-pseudocompact-metacompact-implies-compact.md), whereas $X$ is second countable, pseudocompact and metacompact but not compact, as stated below. The cone is [second countable](../../theorems/uniform-cone-second-countable.md), because [$X$ is](../stratified-strip/second-countable.md). Similarly, it is [metacompact](../../theorems/uniform-cone-metacompact.md) but [not σ-compact](../../theorems/uniform-cone-sigma-compact.md), because $X$ is [metacompact](../stratified-strip/metacompact.md) but [not σ-compact](../stratified-strip/sigma-compact.md).

The space $X$ is [pseudocompact](../stratified-strip/pseudocompact.md) and [a countable union of nowhere dense sets](../stratified-strip/second-category.md), and the cone has the same two properties: it is [pseudocompact](../../theorems/uniform-cone-pseudocompact.md) and [a countable union of nowhere dense sets](../../theorems/uniform-cone-second-category.md).

The space $X$ is [totally disconnected](../stratified-strip/totally-disconnected.md), so every path in it is [constant](../../theorems/totally-disconnected-implies-totally-path-disconnected.md), but the cone is [injectively path connected](../../theorems/uniform-cone-injectively-path-connected-unconditional.md). It is [not locally connected](../../theorems/uniform-cone-locally-connected-reflection.md), since $X$ is not: [locally connected totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md), and $X$ is not discrete. As $X$ is [uncountable](../stratified-strip/cardinality-c.md), [no countable set has a totally disconnected complement](../../theorems/uniform-cone-countable-dispersion.md) in the cone.
