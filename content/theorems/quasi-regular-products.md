---
name: Arbitrary products of quasi-regular spaces
kind: general
concerns:
  properties: [quasi-regular]
status: lean
lean: TopologyByExample.QuasiRegularSpace.pi
---
## Statement

Any product of [quasi-regular](../properties/quasi-regular.md) spaces is quasi-regular.

## Proof

Inside a nonempty open set take a nonempty basic open box. For each restricted coordinate
choose a nonempty open set with closure inside the given coordinate set.
The resulting box is nonempty and open. Its closure lies in the original box by continuity
of each coordinate projection. $\blacksquare$
