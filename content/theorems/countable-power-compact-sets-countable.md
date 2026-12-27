---
name: Compact subsets of countable powers
kind: transfer
operator: countable-power
clauses:
  - [~result.compact-sets-countable, arg1.subsingleton]
  - [~arg1.subsingleton, result.compact-sets-countable]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.CompactSetsCountable.power_iff.mp h,
  fun h ↦ TopologyByExample.CompactSetsCountable.power_iff.mpr h⟩
status: lean
lean: TopologyByExample.CompactSetsCountable.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) of $X$ has
[only countable compact subsets](../properties/compact-sets-countable.md) if and only if $X$ has [at most one point](../properties/subsingleton.md).

## Proof

If $X$ has at most one point, so does its countable power.
Otherwise take any two distinct points of $X$. The injection of
the discrete pair into $X$ induces a continuous injection of the
Cantor set into $X^{\mathbb N}$. Its image is compact and uncountable. $\blacksquare$
