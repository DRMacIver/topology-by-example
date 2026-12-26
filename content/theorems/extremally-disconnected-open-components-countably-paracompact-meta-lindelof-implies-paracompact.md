---
name: Paracompactness of extremally disconnected countably paracompact meta-Lindelöf spaces with open components
kind: implication
hypotheses: [extremally-disconnected, open-components, countably-paracompact, meta-lindelof]
conclusion: paracompact
status: lean
lean: TopologyByExample.BaireComponents.paracompact_meta
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with
[open components](../properties/open-components.md) is
[paracompact](../properties/paracompact.md) if it is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

The meta-Lindelöf property and countable paracompactness give
[compact components](extremally-disconnected-compact-components.md)
by extremal disconnectedness. Since the components are open,
[finite subcovers on the components give a locally finite open refinement](compact-open-components-coverings.md)
of any open cover. $\blacksquare$
