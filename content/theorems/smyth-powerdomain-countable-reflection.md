---
name: Countability of a T₀ space with countable Smyth powerdomain
kind: transfer
operator: smyth-powerdomain
clauses:
  - [~arg1.t0, ~result.countable, arg1.countable]
status: lean
lean: TopologyByExample.SmythPowerdomain.countable_of_countable
---
## Statement

If a [T₀](../properties/t0.md) space $X$ has
[countable](../properties/countable.md)
[Smyth powerdomain](../operators/smyth-powerdomain.md), then $X$ is countable.

## Proof

Send $x$ to the saturation of $\{x\}$. This set is compact, since
every open set containing $x$ covers it. The map is injective because
an open set distinguishing two points also distinguishes their
saturations. $\blacksquare$
