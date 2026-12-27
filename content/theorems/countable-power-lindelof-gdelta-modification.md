---
name: Countable powers with Lindelöf $G_\delta$ modification
kind: transfer
operator: countable-power
clauses:
  - [~result.lindelof-gdelta-modification, arg1.has-focal-point]
  - [~arg1.has-focal-point, result.lindelof-gdelta-modification]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.LindelofGDeltaModification.power_iff.mp h,
  fun h ↦ TopologyByExample.LindelofGDeltaModification.power_iff.mpr h⟩
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.LindelofGDeltaModification.power_iff
---
## Statement

For nonempty $X$, the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md) if and only if $X$ has a [focal point](../properties/has-focal-point.md).

## Proof

A focal point gives one in the [power](countable-power-has-focal-point.md)
and hence in its [modification](gdelta-modification-has-focal-point.md).
Every open cover there contains the whole space.

Suppose instead that each $x\in X$ has a proper open neighbourhood
$U_x$. For $z\in X^{\mathbb N}$ the box
$B_z=\prod_n U_{z_n}$ is a $G_\delta$ set, being a countable
intersection of open cylinders. These boxes cover the power.
If the modification were Lindelöf, we could
[choose a countable subcover](lindelof-gdelta-modification-covers.md)
and list it as $B_{z^0},B_{z^1},\ldots$ with repetitions if needed.
Choosing $w_n\notin U_{z^n_n}$ gives a sequence in none of these
boxes, a contradiction. $\blacksquare$
