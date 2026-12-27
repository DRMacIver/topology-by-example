---
name: 'A nonempty $T_{1/2}$ space has a closed point'
kind: implication
hypotheses: [t-half]
conclusion: has-closed-point
conditions: [nonempty]
status: lean
lean: TopologyByExample.THalfSpace.hasClosedPoint
---
## Statement

A nonempty [$T_{1/2}$](../properties/t-half.md) space has a
[closed point](../properties/has-closed-point.md).

## Proof

If there were no closed points, every singleton would be open. The space
would be discrete, so every point would be closed, a contradiction. $\blacksquare$
