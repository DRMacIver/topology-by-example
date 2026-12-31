---
name: Fundamental group and higher groups of the surface
status: lean
lean: TopologyByExample.ChartLoops.Rudin.Translated.calculation
order: 6
---
## Statement

At every basepoint of [the surface](../index.md), the fundamental
group is free of rank $\mathfrak c$. First integral homology is free
abelian of rank $\mathfrak c$. All higher homotopy groups and all
higher singular homology groups with coefficients in any commutative
ring vanish.

## Proof

The [calculation for Rudin's original surface](../../rudin-manifold/results/fundamental-group.md)
applies unchanged. Place the upper square first and use a well-order
of the other charts in which each copied chart precedes the one
copying it. The changes of vertical parameter are homeomorphisms of
the whole interval. Thus the overlap of a new chart with the preceding
union is still its complement of the central fibre, the disjoint
union of two contractible open rectangles, each meeting the upper
square. There are $\mathfrak c$ charts after the first. The
[fundamental group](../../../theorems/free-groups-two-sided-overlaps.md),
[first homology](../../../theorems/first-homology-two-sided-overlaps.md)
and [higher homology](../../../theorems/homology-two-sided-overlaps.md)
calculations follow. Open square charts give local path connectedness,
so [asphericity](../../../theorems/aspherical-two-sided-overlaps.md)
also follows. $\blacksquare$
