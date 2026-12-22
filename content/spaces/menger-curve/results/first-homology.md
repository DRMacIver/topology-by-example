---
name: Infinitely generated first homology
status: lean
lean: TopologyByExample.MengerCurve.infinite_first_homology
---
## Statement

For every nonzero commutative ring $R$, the first singular homology
group of the Menger curve with coefficients in $R$ is not finitely
generated as an $R$-module.

## Proof

The Menger curve is compact metrizable, hence normal Hausdorff,
and has [covering dimension at most one](../dim-at-most-one.md).
[Every nonempty open subset contains a circle](circles.md), so
the [small circles obstruction](../../../theorems/dimension-one-small-circles-first-homology.md)
applies. $\blacksquare$
