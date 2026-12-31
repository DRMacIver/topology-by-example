---
name: 'Hereditarily paracompact KC spaces are strongly KC'
kind: implication
hypotheses: [hereditarily-paracompact, kc-space]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.CompactRadialLayers.stronglyKC_hp
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[KC](../properties/kc-space.md) space is [strongly KC](../properties/strongly-kc.md).

## Proof

Each countably compact subset is paracompact, hence
[compact](paracompact-countably-compact-implies-compact.md).
The KC property makes it closed. $\blacksquare$
