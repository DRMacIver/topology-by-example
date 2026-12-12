---
name: Every $G_\delta$ space is countably metacompact
kind: implication
hypotheses:
- gdelta-space
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.GDeltaSpace.countablyMetacompact
cross_ids:
  pi-base:
  - T000388
---
## Statement

Every $G_\delta$ space is countably metacompact.

## Proof

Apply the [closed $G_\delta$ criterion](closed-gdelta-implies-countably-metacompact.md) to the whole space. $\blacksquare$
