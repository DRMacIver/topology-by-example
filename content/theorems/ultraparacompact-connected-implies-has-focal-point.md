---
name: 'Connected nonempty ultraparacompact spaces have a focal point'
kind: implication
hypotheses: [ultraparacompact, connected]
conclusion: has-focal-point
conditions: [nonempty]
status: lean
lean: TopologyByExample.UltraparacompactSpace.focal
---
## Statement

Every nonempty [connected](../properties/connected.md) [ultraparacompact](../properties/ultraparacompact.md)
space has [a focal point](../properties/has-focal-point.md).

## Proof

There is only one component, so [a least point](ultraparacompact-least-points.md)
of that component has no proper neighbourhood. $\blacksquare$
