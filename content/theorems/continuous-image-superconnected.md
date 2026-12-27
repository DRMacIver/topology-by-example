---
name: "Superconnected spaces under continuous surjections"
kind: general
concerns: {properties: [superconnected]}
status: lean
lean: TopologyByExample.SuperconnectedSpace.image
---
## Statement

Every continuous image of a [superconnected](../properties/superconnected.md) space is [superconnected](../properties/superconnected.md).

## Proof

Take the inverse images of the finitely many nonempty open sets. They are
open and nonempty. A common point of their closures maps into all
the original closures by continuity. $\blacksquare$
