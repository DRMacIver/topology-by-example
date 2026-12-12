---
name: Topologist's sine curve chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.Spaces.TopologistsSineCurveChain.not_compact)"}
lean:
  type: TopologyByExample.Spaces.TopologistsSineCurveChain.Space
  module: TopologyByExample.Spaces.TopologistsSineCurveChain
forms:
  subject: the topologist's sine curve chain
---
## Definition

An infinite sequence of copies of the [closed topologist's sine curve](../closed-topologists-sine-curve/index.md) joined end to end inside the countable product of the curve, oriented so that the graph endpoint is placed on the left precisely at square indices $n = r^2$ and on the right otherwise.

## Description

This space is locally compact, noncompact, separable, and completely metrizable, yet it has the fixed-point property. Because each block has the fixed-point property and its two path components are topologically asymmetric (one dense, one closed), a fixed-point-free self-map would have to shift all joints forward by an eventually constant number of blocks, which is ruled out by the unboundedly growing gaps between consecutive squares.
