---
name: Locally metrizable
role: secondary
cross_ids:
  pi-base: P000082
lean: TopologyByExample.LocallyMetrizableSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyMetrizableSpace_iff
forms:
  adjective: locally metrizable
  predicate: is locally metrizable
  negation: is not locally metrizable
  plural: are locally metrizable
  plural_negation: are not locally metrizable
---
## Definition

A space is **locally metrizable** if every point has a [metrizable](metrizable.md) neighbourhood in the subspace topology.

## Motivation

Local metrizability captures spaces that admit a metric locally around every point without necessarily admitting a single global metric, including all [locally Euclidean](locally-euclidean.md) spaces and manifolds. By Smirnov's metrization theorem, a [Hausdorff](t2.md) locally metrizable space is [metrizable](metrizable.md) if and only if it is [paracompact](paracompact.md), making paracompactness the exact global obstruction. Non-Hausdorff examples such as the line with two origins and non-paracompact examples such as the long line show how local metrizability can fail to globalise.
