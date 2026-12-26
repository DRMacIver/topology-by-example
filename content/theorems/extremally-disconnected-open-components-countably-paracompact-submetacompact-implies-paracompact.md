---
name: Paracompactness of extremally disconnected countably paracompact submetacompact spaces with open components
kind: implication
hypotheses: [extremally-disconnected, open-components, countably-paracompact, submetacompact]
conclusion: paracompact
status: lean
lean: TopologyByExample.BaireComponents.paracompact_submeta
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
[submetacompact](../properties/submetacompact.md) space with
[open components](../properties/open-components.md) is
[paracompact](../properties/paracompact.md) if it is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

By extremal disconnectedness and the two covering properties,
[each component is compact](extremally-disconnected-compact-components.md).
Since the components are open, [choosing a finite subcover on each
component](compact-open-components-coverings.md) gives a locally finite open
refinement of any open cover. $\blacksquare$
