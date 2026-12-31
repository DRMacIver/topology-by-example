---
name: 'Nonempty hyperconnected biconnected T₁ spaces have the fixed-point property'
kind: implication
hypotheses: [hyperconnected, biconnected, t1]
conditions: [nonempty]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.CantorUltrafilter.biconnected_fixed
---
## Statement

Every nonempty [hyperconnected](../properties/hyperconnected.md)
[biconnected](../properties/biconnected.md) [T₁](../properties/t1.md)
space has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Since the space is nonempty, a constant self-map has a value and
fixes it. For a nonconstant continuous
self-map the space has at least two points, so the
[common fixed-point theorem](biconnected-common-fixed-points.md)
applied to that one map gives a dense open set of fixed points. $\blacksquare$
