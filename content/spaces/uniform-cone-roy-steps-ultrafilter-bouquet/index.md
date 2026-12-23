---
name: "Uniform-height cone over the bouquet of copies of a countable connected space along an ultrafilter"
construction:
  operator: uniform-cone
  args: [roy-steps-ultrafilter-bouquet]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone TopologyByExample.RoyUltraBouquet"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the uniform-height cone over the bouquet of copies of a countable connected space along an ultrafilter"
---
## Definition

Let $X$ be the [bouquet of copies of a countable connected space along an ultrafilter](../roy-steps-ultrafilter-bouquet/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$.

## Description

The space $X$ is [countable](../roy-steps-ultrafilter-bouquet/countable.md) and [connected](../roy-steps-ultrafilter-bouquet/connected.md), so [every continuous real function on it is constant](../../theorems/connected-countable-implies-strongly-connected.md).

The cone is [Urysohn](../../theorems/uniform-cone-urysohn.md) and [semiregular](../../theorems/uniform-cone-semiregular.md) but [not functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md), since $X$ is [Urysohn](../roy-steps-ultrafilter-bouquet/urysohn.md) and [semiregular](../roy-steps-ultrafilter-bouquet/semiregular.md) but [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). It is [not regular](../../theorems/uniform-cone-regular-reflection.md), since $X$ is not: [countable connected $T_1$ spaces with more than one point are not regular](../../theorems/regular-connected-uncountable.md).

As $X$ is countable, the cone is [σ-compact](../../theorems/uniform-cone-sigma-compact.md) and [separable](../../theorems/uniform-cone-separable.md), and it has [at most $\mathfrak c$ points](../../theorems/uniform-cone-cardinality-at-most-c.md). It has exactly $\mathfrak c$ points, because it contains injective paths, as stated below. It is [countably tight](../../theorems/uniform-cone-countable-tightness.md) but [not sequential](../../theorems/uniform-cone-sequential.md), because $X$ is countable, hence countably tight, but [not sequential](../roy-steps-ultrafilter-bouquet/sequential.md). It is [pseudocompact](../../theorems/uniform-cone-pseudocompact.md), because [$X$ is](../../theorems/strongly-connected-implies-pseudocompact.md), and it is [a countable union of nowhere dense sets](../../theorems/uniform-cone-second-category.md), because $X$ is: the connected space $X$ has [no isolated points](../../theorems/connected-t1-has-isolated-point-implies-subsingleton.md), and [countable $T_1$ spaces without isolated points are meagre](../../theorems/countable-t1-second-category-implies-isolated-point.md).

The cone is [injectively path connected](../../theorems/uniform-cone-injectively-path-connected-unconditional.md). It is [locally connected](../../theorems/uniform-cone-locally-connected.md), because [$X$ is](../roy-steps-ultrafilter-bouquet/locally-connected.md). It is [not locally path connected](../../theorems/uniform-cone-locally-path-connected-reflection.md), since $X$ is not: every path in $X$ is [constant](../../theorems/countable-t1-implies-totally-path-disconnected.md), and [locally path connected spaces with this property are discrete](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md).
