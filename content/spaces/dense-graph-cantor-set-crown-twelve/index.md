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

The space $X$ is [second countable](../cantor-set-crown-twelve/second-countable.md), [Urysohn](../cantor-set-crown-twelve/urysohn.md) and [semiregular](../cantor-set-crown-twelve/semiregular.md), but not [functionally Hausdorff](../cantor-set-crown-twelve/functionally-hausdorff.md). The same holds for $G(X)$, by the results on [countable bases](../../theorems/dense-graph-countable-base.md), [separation of points](../../theorems/dense-graph-hausdorff-separation.md) and [regularity](../../theorems/dense-graph-regularity.md) in such graphs. The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
