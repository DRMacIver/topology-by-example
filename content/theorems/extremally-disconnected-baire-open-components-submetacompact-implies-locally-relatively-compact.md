---
name: Local relative compactness of extremally disconnected submetacompact Baire spaces with open components
kind: implication
hypotheses: [extremally-disconnected, baire, open-components, submetacompact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.BaireComponents.locallyRelativelyCompact_baire
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
[Baire space](../properties/baire.md) with [open components](../properties/open-components.md)
is [locally relatively compact](../properties/locally-relatively-compact.md)
if it is [submetacompact](../properties/submetacompact.md).

## Proof

Every submetacompact space is
[countably metacompact](submetacompact-implies-countably-metacompact.md),
which under the Baire and component hypotheses together with extremal
disconnectedness yields
[countable paracompactness](extremally-disconnected-baire-open-components-countably-metacompact-implies-countably-paracompact.md).
It follows that [each point has an open neighbourhood with compact closure](extremally-disconnected-open-components-countably-paracompact-submetacompact-implies-locally-relatively-compact.md).
$\blacksquare$
