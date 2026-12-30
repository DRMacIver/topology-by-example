---
name: 'A dense compact set gives finite covers by closures'
kind: general
concerns:
  properties: [quasi-h-closed, compact]
status: lean
lean: TopologyByExample.HalfLineBridges.dense_compact
---
## Statement

A space containing a dense compact subset is
[quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Given an open cover, take finitely many members covering the compact
subset. Their union is dense. This is the
[finite dense union criterion](quasi-h-closed-dense-union.md)
for quasi-H-closedness. $\blacksquare$
