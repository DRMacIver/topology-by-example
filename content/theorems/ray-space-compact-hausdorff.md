---
name: Compact Hausdorff subspaces of ray spaces are metrizable
kind: general
concerns: {operators: [ray-resolution], properties: [compact, t2, metrizable]}
status: lean
lean: TopologyByExample.RayResolution.metrizable_of_compact
---
## Statement

Every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) subspace of a
[ray space](../operators/ray-resolution.md) is
[metrizable](../properties/metrizable.md).

## Proof

The subspace is Lindelöf by compactness, hence
[second countable](ray-space-label-support.md). A compact Hausdorff
space is regular, so the Urysohn metrisation theorem applies.
$\blacksquare$
