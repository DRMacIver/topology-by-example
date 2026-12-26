---
name: Isolated points of quasi-regular spaces are closed
kind: general
concerns:
  properties: [quasi-regular]
status: lean
lean: TopologyByExample.QuasiRegularSpace.isClosed_singleton
---
## Statement

In a [quasi-regular](../properties/quasi-regular.md) space every open singleton is closed.

## Proof

The singleton contains the closure of a nonempty open set.
That open set must be the singleton itself. $\blacksquare$
