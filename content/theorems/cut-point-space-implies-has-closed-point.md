---
name: 'Cut-point spaces have closed points'
kind: implication
hypotheses: [cut-point-space]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.CutPointSpace.closedPoint
---
## Statement

Every [cut-point space](../properties/cut-point-space.md) has a
[closed point](../properties/has-closed-point.md).

## Proof

If no point were closed, [all points would be open](cut-point-space-open-or-closed.md).
The space would be discrete, in which case every point is closed,
contradicting nonemptiness. $\blacksquare$
