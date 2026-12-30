---
name: The two atlases give nonhomeomorphic spaces
status: lean
lean: TopologyByExample.RudinDiagonal.not_homeomorphic
order: 4
---
## Statement

The surface with vertical translations is not homeomorphic to
[Rudin's surface with piecewise linear changes](../../rudin-manifold/index.md).

## Proof

A homeomorphism would induce a homeomorphism of the squares carrying
the [first diagonal](../gdelta-diagonal.md), a $G_\delta$, to the
second. This would make the second diagonal
[small](../../../theorems/gdelta-diagonal-implies-small-diagonal.md),
contradicting [the obstruction from fixed depths](../../rudin-manifold/small-diagonal.md). $\blacksquare$
