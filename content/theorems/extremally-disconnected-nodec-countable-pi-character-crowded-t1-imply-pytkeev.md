---
name: 'Crowded T₁ extremally disconnected nodec spaces of countable π-character are Pytkeev'
kind: implication
hypotheses: [t1, countable-pi-character, extremally-disconnected, nodec, ~has-isolated-point]
conclusion: pytkeev
status: lean
lean: TopologyByExample.RigidTraces.crowded_local
---
## Statement

A [$T_1$](../properties/t1.md)
[extremally disconnected](../properties/extremally-disconnected.md)
[nodec](../properties/nodec.md) space of
[countable π-character](../properties/countable-pi-character.md)
without [isolated points](../properties/has-isolated-point.md)
has the [Pytkeev property](../properties/pytkeev.md).

## Proof

The empty set of isolated points is closed. Apply the
[isolated point criterion](nodec-pytkeev-isolated.md). $\blacksquare$
