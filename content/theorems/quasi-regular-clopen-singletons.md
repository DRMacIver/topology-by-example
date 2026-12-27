---
name: Isolated points in quasi-regular spaces are closed
kind: general
concerns:
  properties: [quasi-regular, has-isolated-point, has-closed-point]
status: lean
lean: TopologyByExample.QuasiRegularSpace.clopen_singleton
---
## Statement

In a [quasi-regular](../properties/quasi-regular.md) space, every open singleton is clopen.

## Proof

A nonempty open set whose closure lies in $\{x\}$ must equal $\{x\}$ itself.
Quasi-regularity gives such a set whenever $\{x\}$ is open. $\blacksquare$
