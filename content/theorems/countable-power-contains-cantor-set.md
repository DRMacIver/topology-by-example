---
name: Cantor copies in countable powers
kind: transfer
operator: countable-power
clauses:
  - [~result.contains-cantor-set, ~arg1.indiscrete]
  - [result.contains-cantor-set, arg1.indiscrete]
lean_proof: >-
  ⟨fun h i ↦ TopologyByExample.ContainsCantorSet.power_iff.mp h i,
  or_iff_not_imp_right.mpr TopologyByExample.ContainsCantorSet.power_iff.mpr⟩
status: lean
lean: TopologyByExample.ContainsCantorSet.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) of $X$ [contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ is not [indiscrete](../properties/indiscrete.md).

## Proof

If $X$ is indiscrete, so is its power, which therefore
[has no Cantor copy](contains-cantor-set-not-indiscrete.md).
Otherwise choose a proper nonempty open set $U$, with $x\in U$
and $y\notin U$. The two points $(x,y)$ and $(y,x)$ form a
discrete subspace of $X^2$, separated in that subspace by
$U\times X$ and $X\times U$. Taking its countable power gives
a Cantor set in $(X^2)^{\mathbb N}$, which is homeomorphic to
$X^{\mathbb N}$ by interleaving the coordinates. $\blacksquare$
