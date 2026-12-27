---
name: Small diagonals of countable powers
kind: transfer
operator: countable-power
clauses:
  - [~result.small-diagonal, arg1.small-diagonal]
  - [~result.small-diagonal, arg1.t1]
  - [~arg1.small-diagonal, ~arg1.t1, result.small-diagonal]
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.SmallDiagonal.power_iff.mp h).1,
  fun h ↦ (TopologyByExample.SmallDiagonal.power_iff.mp h).2,
  fun h k ↦ TopologyByExample.SmallDiagonal.power_iff.mpr ⟨h, k⟩⟩
status: lean
lean: TopologyByExample.SmallDiagonal.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [small diagonal](../properties/small-diagonal.md) if and only if $X$ has a small diagonal and is [T₁](../properties/t1.md).

## Proof

The reverse implication follows from
[countable products](small-diagonal-countable-products.md).
Conversely, the constant sequences yield a
[continuous injection](small-diagonal-injections.md) of $X$ into its power.
If $X$ is not T₁ it has two different points, so $X^{\mathbb N}$ contains
a copy of the set of binary sequences and is uncountable. Prepending
one entry identifies $X\times X^{\mathbb N}$ with $X^{\mathbb N}$.
The [product criterion](small-diagonal-binary-products.md) would
therefore force $X$ to be T₁. $\blacksquare$
