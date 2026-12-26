---
name: Local relative compactness of extremally disconnected countably paracompact meta-Lindelöf spaces with open components
kind: implication
hypotheses: [extremally-disconnected, open-components, countably-paracompact, meta-lindelof]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.BaireComponents.locallyRelativelyCompact_meta
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with
[open components](../properties/open-components.md) is
[locally relatively compact](../properties/locally-relatively-compact.md)
if it is [countably paracompact](../properties/countably-paracompact.md).

## Proof

The components are [compact](extremally-disconnected-compact-components.md)
by extremal disconnectedness, countable paracompactness and the meta-Lindelöf
property. Each point therefore has its component as an
[open neighbourhood with compact closure](compact-open-components-coverings.md).
$\blacksquare$
