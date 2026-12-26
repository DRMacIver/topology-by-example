---
name: Local relative compactness of extremally disconnected countably paracompact submetacompact spaces with open components
kind: implication
hypotheses: [extremally-disconnected, open-components, countably-paracompact, submetacompact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.BaireComponents.locallyRelativelyCompact_submeta
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
[submetacompact](../properties/submetacompact.md) space with
[open components](../properties/open-components.md) is
[locally relatively compact](../properties/locally-relatively-compact.md)
if it is [countably paracompact](../properties/countably-paracompact.md).

## Proof

By extremal disconnectedness, countable paracompactness and submetacompactness,
[each component is compact](extremally-disconnected-compact-components.md).
These components are [open neighbourhoods with compact closure](compact-open-components-coverings.md)
of all their points. $\blacksquare$
