---
name: 'Every point lies in the closure of an open petal'
kind: general
concerns:
  properties: [countable-pi-character]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.petal_at
---
## Statement

In the [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
over a nonempty space, every point lies in the closure of at least
one open petal.

## Proof

Pick a fan copy containing the point. The trace of any open
neighbourhood on this copy is a nonempty open subset of the fan.
It cannot consist only of the foot, the apex or both, since such a
set would be a proper nonempty clopen subset of the connected fan.
Thus the neighbourhood meets the open petal in that copy. $\blacksquare$
