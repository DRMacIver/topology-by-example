---
name: 'A countable power has $\alpha_{1.5}$ exactly when its base has $\alpha_1$'
kind: transfer
operator: countable-power
clauses:
  - [~result.alpha-1-5, arg1.alpha-1]
  - [~arg1.alpha-1, result.alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.half_power_nat_iff
lean_proof: >-
  ⟨TopologyByExample.Alpha.half_power_nat_iff.mp,
   TopologyByExample.Alpha.half_power_nat_iff.mpr⟩
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [$\alpha_{1.5}$](../properties/alpha-1-5.md) if and only if
$X$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Suppose the power has $\alpha_{1.5}$. This property
[passes to subspaces](alpha-properties-hereditary.md), so it holds
in the square, embedded by $(x,y)\mapsto(x,y,y,\ldots)$.
If $X$ has a convergent sequence of distinct points, the
[product argument](product-alpha-1-5-convergent-sequence.md)
gives $\alpha_1$ in $X$. If there is no such sequence,
[$\alpha_1$ is vacuous](not-has-nontrivial-convergent-sequence-implies-alpha-1.md).

Conversely, $\alpha_1$ [passes to the countable power](countable-power-alpha-1.md)
and [implies $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md).
$\blacksquare$
