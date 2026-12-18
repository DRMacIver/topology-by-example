---
name: Compact extremally disconnected hereditarily paracompact spaces are Noetherian
kind: implication
hypotheses: [extremally-disconnected, hereditarily-paracompact, compact]
conclusion: noetherian
status: lean
lean: TopologyByExample.StoneClasses.noetherian
---
## Statement

Every [compact](../properties/compact.md)
[extremally disconnected](../properties/extremally-disconnected.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space is [Noetherian](../properties/noetherian.md).

## Proof

In this setting [every subset of a compact set is compact](extremally-disconnected-hereditarily-paracompact-implies-coherent.md).
Apply this to the entire space. Every subset is compact, which is
equivalent to being Noetherian. $\blacksquare$
