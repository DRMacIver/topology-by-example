---
name: 'A local π-base test for the Pytkeev property'
kind: implication
hypotheses: [t1, nodec, extremally-disconnected, countable-pi-character, ~has-isolated-point]
conclusion: pytkeev
status: lean
lean: TopologyByExample.RigidTraces.crowded_local
---
## Statement

A crowded [$T_1$](../properties/t1.md)
[extremally disconnected](../properties/extremally-disconnected.md)
[nodec](../properties/nodec.md) space of
[countable π-character](../properties/countable-pi-character.md)
has the [Pytkeev property](../properties/pytkeev.md).

## Proof

The empty set of isolated points is closed. Apply the
[isolated point criterion](nodec-pytkeev-isolated.md). $\blacksquare$
