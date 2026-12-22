---
name: Dismantling a finite space onto a prescribed point
kind: general
concerns:
  properties: [finite, t0, contractible, pointed-contractions]
status: lean
lean: TopologyByExample.FinitePoset.pointed_contraction_iff_dismantles
---
## Statement

Let $p$ belong to a [finite](../properties/finite.md)
[$T_0$ space](../properties/t0.md) $X$, ordered by $x \leq y$ when
$x \in \overline{\{y\}}$. There is a
[pointed contraction](../properties/pointed-contractions.md) of $X$ at
$p$ if and only if one can delete
[beat points](finite-t0-relative-beat-points.md) successively until
only $p$ remains. At each step one uses the order on the remaining
points.

## Proof

Deleting a beat point $x$ gives a retract. Send $x$ to the least point
strictly above it or the greatest point strictly below it, as applicable,
and fix every other point. This map preserves the order and so is
continuous. As a self-map it is pointwise comparable with the identity.
It is therefore [homotopic to the identity](finite-t0-contractible-pointed-contraction.md)
while fixing the retract. Composing these deformations along a sequence of
deletions ending at $p$ gives the required contraction.

Conversely, suppose $X$ admits a contraction fixing $p$ and has more
than one point. Since the constant map with value $p$ differs from the
identity, the [relative homotopy criterion](finite-t0-relative-beat-points.md)
gives a beat point other than $p$. Delete it. The resulting
[retract still contracts fixing $p$](pointed-contraction-retract.md).
Induction on the number of points completes the deletion sequence.
$\blacksquare$
