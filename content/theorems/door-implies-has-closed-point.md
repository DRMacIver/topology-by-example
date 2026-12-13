---
name: Every nonempty door space has a closed point
kind: implication
hypotheses:
- door
conclusion: has-closed-point
status: lean
lean: TopologyByExample.DoorSpace.hasClosedPoint
conditions:
- nonempty
cross_ids:
  pi-base:
  - T000649
---
## Statement

Every nonempty door space has a closed point.

## Proof

Any nonisolated point is closed by the door property. If all points are isolated then the space is discrete and every point is closed. $\blacksquare$
