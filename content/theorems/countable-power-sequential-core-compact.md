---
name: 'Sequential powers of core-compact spaces'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.sequential, ~arg1.core-compact, result.sequential]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.sequential_core_pi
lean_proof: >-
  fun _ _ ↦ TopologyByExample.Alpha.CompactProducts.sequential_core_pi (Y := fun _ : ℕ ↦ X)
---
## Statement

The [countable power](../operators/countable-power.md) of a
[core-compact](../properties/core-compact.md)
[sequential](../properties/sequential.md) space is sequential.

## Proof

We prove this for a countable product of possibly different spaces
with these properties. Take a sequentially closed subset $A$ and
$x\in\overline A$. In each factor choose an open neighbourhood
$V_i$ of $x_i$ with [$V_i\ll X_i$](../glossary/way-below-relation.md).

Fix a finite set $J$ of coordinates and write $p_J$ for projection.
Let $C$ consist of all $z$ in the $J$-subproduct such that for every
choice of open sets $T_i$ with $V_i\ll T_i$ for $i\notin J$ there
is $a\in A$ with
$$
 p_J(a)=z,\qquad a(i)\in T_i\quad(i\notin J).
$$
We show $C$ is sequentially closed. Let $z_n\in C$ tend to $z$ and
fix such $T_i$. By [interpolation](way-below-interpolation.md)
choose open $W_i$ with $V_i\ll W_i\ll T_i$. Lift $z_n$ to $a_n\in A$
with $a_n(i)\in W_i$ off $J$. As in the
[open box argument](core-compact-sequential-open-boxes.md),
a subsequence converges off $J$ to a point of $\prod_{i\notin J}T_i$.
On $J$ it converges to $z$. Its limit belongs to $A$, as required.

The finite subproduct is sequential by the
[binary product theorem](product-sequential-core-compact.md), so
$C$ is closed. Every basic neighbourhood of $p_J(x)$ meets $C$.
Indeed, impose its conditions on $J$ and ask for membership in $V_i$
elsewhere. The [resulting box meets $A$](core-compact-sequential-open-boxes.md)
and the projection of any such point lies in $C$.
Thus $p_J(x)\in C$. Taking $T_i=X_i$ gives a point of $A$ matching
$x$ on $J$. Letting the finite sets increase to all coordinates gives
a sequence in $A$ tending to $x$, so $x\in A$. $\blacksquare$
