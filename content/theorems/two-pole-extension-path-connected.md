---
name: The two-pole extension of a nonempty space is path connected
kind: transfer
operator: two-pole-extension
clauses:
  - [result.path-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.TwoPoleExtension.pathConnected
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) of a
nonempty space is [path connected](../properties/path-connected.md).

## Proof

The two [open extensions](../operators/open-extension.md) are
[contractible](open-extension-contractible.md), hence path connected.
They cover the space and meet in the original nonempty space.
$\blacksquare$
