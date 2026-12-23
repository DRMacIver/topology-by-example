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

A locally metrizable space has a metric near each point, but the metrics need not combine into one for the whole space. Every [locally Euclidean](../theorems/locally-euclidean-implies-locally-metrizable.md) space is an example. The [long line](../spaces/long-line/index.md) and the [line with two origins](../spaces/line-two-origins/index.md) are locally metrizable but not metrizable, the first because it is too long and the second because it is not Hausdorff. For Hausdorff spaces [paracompactness](paracompact.md) is exactly what is missing: a paracompact Hausdorff locally metrizable space is [metrizable](metrizable.md).
