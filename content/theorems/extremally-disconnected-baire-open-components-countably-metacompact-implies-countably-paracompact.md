---
name: Countable paracompactness from countable metacompactness on extremally disconnected Baire spaces with open components
kind: implication
hypotheses: [extremally-disconnected, baire, open-components, countably-metacompact]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.BaireComponents.countablyParacompact
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
[Baire space](../properties/baire.md) with [open components](../properties/open-components.md)
is [countably paracompact](../properties/countably-paracompact.md)
if it is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Given a countable open cover, take a point-finite open refinement covering the
space. Under these hypotheses
[every point-finite open family is locally finite](extremally-disconnected-baire-open-components-point-finite.md),
so this refinement suffices. $\blacksquare$
