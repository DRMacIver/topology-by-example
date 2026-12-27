---
name: 'No homotopy domination by a planar space'
status: lean
lean: TopologyByExample.MengerCurve.not_homotopic_id_of_planar
order: 12
---
## Statement

Let $Y$ be any space admitting a continuous injection into the plane.
There are no continuous maps $f:M\to Y$, $g:Y\to M$ with $gf$
homotopic to the identity of the Menger curve.

## Proof

Every neighbourhood in the Menger curve [contains an embedded circle](circles.md).
Since the curve is metrisable of [dimension at most one](../dim-at-most-one.md),
a map homotopic to the identity [fixes every point](../../../theorems/small-circles-homotopies.md).
Thus $gf$ would be the identity, making $f$ injective. Composing with
the given plane map contradicts [nonplanarity](nonplanar.md). $\blacksquare$
