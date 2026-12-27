---
name: 'Metrizable spaces have point-countable bases'
kind: general
concerns:
  properties: [metrizable]
status: lean
lean: TopologyByExample.LadderSystems.pointCountable_of_metric
---
## Statement

Each metrizable space has a point-countable basis.

## Proof

Choose a [$\sigma$-locally finite basis](metrizable-implies-sigma-locally-finite-base.md).
Each locally finite layer has only finitely many members containing
a given point, and there are only countably many layers. $\blacksquare$
