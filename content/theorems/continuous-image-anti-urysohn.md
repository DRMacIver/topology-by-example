---
name: "Anti-Urysohn spaces under continuous surjections"
kind: general
concerns: {properties: [anti-urysohn]}
status: lean
lean: TopologyByExample.AntiUrysohnSpace.image
---
## Statement

Every continuous image of an [anti-Urysohn](../properties/anti-urysohn.md) space is [anti-Urysohn](../properties/anti-urysohn.md).

## Proof

Take the inverse images of the two nonempty open sets. They are
open and nonempty. A common point of their closures maps into all
the original closures by continuity. $\blacksquare$
