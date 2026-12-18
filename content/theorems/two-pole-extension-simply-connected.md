---
name: The two-pole extension of a nonempty path connected space is simply connected
kind: transfer
operator: two-pole-extension
clauses:
  - [~arg1.path-connected, result.simply-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.TwoPoleExtension.simplyConnected
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.TwoPoleExtension.simplyConnected"
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) of a nonempty
[path connected](../properties/path-connected.md) space is
[simply connected](../properties/simply-connected.md).

## Proof

The complements of the two poles form an open cover by
[contractible open extensions](open-extension-contractible.md).
Their intersection is the original nonempty path connected space,
so van Kampen's theorem gives simple connectedness. $\blacksquare$
