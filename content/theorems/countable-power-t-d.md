---
name: A countable power is $T_D$ iff its factor is T₁
kind: transfer
operator: countable-power
clauses:
  - [~result.t-d, arg1.t1]
  - [~arg1.t1, result.t-d]
lean_proof: "⟨TopologyByExample.tdSpace_countablePower_iff.mp, TopologyByExample.tdSpace_countablePower_iff.mpr⟩"
status: lean
lean: TopologyByExample.tdSpace_countablePower_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[$T_D$](../properties/t-d.md) if and only if $X$ is [T₁](../properties/t1.md).

## Proof

Suppose every singleton in the power is locally closed. Let
$y\in\overline{\{x\}}$ in $X$. Write the singleton of the constant
sequence at $x$ as $U\cap F$ with $U$ open and $F$ closed.
Change one coordinate to $y$, choosing it outside the finite set
restricted by a basic neighbourhood inside $U$. The modified sequence
is in $U$ and in the closure of the original singleton, hence in $F$.
It must be unchanged, so $y=x$.

Conversely, the [power of a T₁ space is T₁](countable-power-t1.md),
so all its singletons are closed. $\blacksquare$
