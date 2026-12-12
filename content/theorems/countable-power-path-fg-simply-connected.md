---
name: Finite generation in the countable power of a path-connected space forces simple connectedness
kind: transfer
operator: countable-power
conditions: [arg1.nonempty]
clauses:
  - [~arg1.path-connected, ~result.finitely-generated-fundamental-group, arg1.simply-connected]
status: lean
lean: TopologyByExample.CWComplexes.piNat_fg_simplyConnected
---
## Statement

If $X$ is nonempty and [path connected](../properties/path-connected.md)
and its [countable power](../operators/countable-power.md) has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then $X$ is [simply connected](../properties/simply-connected.md).

## Proof

The [fundamental groups of the factor are trivial](countable-power-fg-trivial.md),
so every loop in $X$ is nullhomotopic. Together with nonempty path
connectedness this is simple connectedness. $\blacksquare$
