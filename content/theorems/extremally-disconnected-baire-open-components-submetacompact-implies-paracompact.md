---
name: Paracompactness of extremally disconnected submetacompact Baire spaces with open components
kind: implication
hypotheses: [extremally-disconnected, baire, open-components, submetacompact]
conclusion: paracompact
status: lean
lean: TopologyByExample.BaireComponents.paracompact_baire
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
[Baire space](../properties/baire.md) with [open components](../properties/open-components.md)
is [paracompact](../properties/paracompact.md) if it is
[submetacompact](../properties/submetacompact.md).

## Proof

Submetacompactness gives
[countable metacompactness](submetacompact-implies-countably-metacompact.md).
The Baire property, extremal disconnectedness and openness of the components
then give [countable paracompactness](extremally-disconnected-baire-open-components-countably-metacompact-implies-countably-paracompact.md).
With the other hypotheses this gives
[paracompactness](extremally-disconnected-open-components-countably-paracompact-submetacompact-implies-paracompact.md).
$\blacksquare$
