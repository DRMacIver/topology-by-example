---
name: 'The Volterra property descends from a countable power'
kind: transfer
operator: countable-power
clauses:
  - [~result.volterra, arg1.volterra]
status: lean
lean: TopologyByExample.VolterraSpace.of_power
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [Volterra](../properties/volterra.md), then $X$ is Volterra.

## Proof

The first projection is continuous, open and surjective, the last
because it takes each constant sequence to its common value.
Use [preservation under open maps with dense range](open-image-volterra.md). $\blacksquare$
