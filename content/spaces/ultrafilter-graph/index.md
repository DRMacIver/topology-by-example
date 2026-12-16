---
name: Complete graph on the single ultrafilter space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by have := TopologyByExample.UltrafilterGraph.nontrivial; infer_instance"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.UltrafilterGraph.nontrivial}
lean:
  type: TopologyByExample.UltrafilterGraph.Space
  module: TopologyByExample.Spaces.UltrafilterGraph
forms:
  subject: the complete graph on the single ultrafilter space
---
## Definition

Take the [graph on a dense set](../../operators/dense-graph.md) in the
[single ultrafilter space](../single-ultrafilter/index.md), specifically
choosing **all** vertices as endpoints, including the ultrafilter point.
Thus each ordered pair of distinct vertices supports countably many edges.

## Description

This choice makes every tube [path connected](locally-path-connected.md)
while the closed vertex set prevents the graph from being
[sequential](sequential.md). The graph still has
[countable tightness](countable-tightness.md).
