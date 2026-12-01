---
name: Scattered metrizable spaces are completely metrizable
kind: implication
hypotheses: [scattered, metrizable]
conclusion: completely-metrizable
status: lean
lean: TopologyByExample.isCompletelyMetrizableSpace_of_scatteredSpace
---
## Statement

Every [scattered](../properties/scattered.md), [metrizable](../properties/metrizable.md)
space is [completely metrizable](../properties/completely-metrizable.md).

## Proof

Choose a compatible metric and embed the space in its metric completion. Its
image is a [scattered subspace of a metric space, hence a $G_\delta$ set](scattered-metric-subspaces-g-delta.md).
A [$G_\delta$ subspace of a completely metrizable space is completely metrizable](g-delta-completely-metrizable.md).
Transporting a compatible complete metric along the embedding gives the result.
$\blacksquare$
