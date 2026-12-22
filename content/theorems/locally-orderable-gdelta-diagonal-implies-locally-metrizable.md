---
name: 'A $G_\delta$ diagonal metrizes orderable neighbourhoods'
kind: implication
hypotheses: [locally-orderable, gdelta-diagonal]
conclusion: locally-metrizable
status: lean
lean: TopologyByExample.LocallyOrderableSpace.localMetricDiagonal
cross_ids:
  pi-base: [T000756]
---
## Statement

Every locally orderable space with a $G_\delta$ diagonal is locally metrizable.

## Proof

Each orderable neighbourhood has a $G_\delta$ diagonal, by
intersecting the defining open sets with the square of the
neighbourhood. It is therefore
[metrizable](linearly-orderable-gdelta-diagonal-implies-metrizable.md).
$\blacksquare$
