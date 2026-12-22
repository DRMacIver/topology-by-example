---
name: Graph on a dense set in the two sheets of the Cantor set stratified by the crown with twelve elements
construction:
  operator: dense-graph
  args: [cantor-set-crown-twelve]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.CrownCantor.Space"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the two sheets of the Cantor set stratified by the crown with twelve elements
---
## Definition

Let $X$ be the space of [two sheets of the Cantor set stratified by the crown with twelve elements](../cantor-set-crown-twelve/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [Urysohn](../cantor-set-crown-twelve/urysohn.md), [second countable](../cantor-set-crown-twelve/second-countable.md) and [semiregular](../cantor-set-crown-twelve/semiregular.md), but it is not [functionally Hausdorff](../cantor-set-crown-twelve/functionally-hausdorff.md). So $G(X)$ is [Urysohn](../../theorems/dense-graph-hausdorff-separation.md), [second countable](../../theorems/dense-graph-countable-base.md) and [semiregular](../../theorems/dense-graph-regularity.md), but not [functionally Hausdorff](../../theorems/dense-graph-hausdorff-separation.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
