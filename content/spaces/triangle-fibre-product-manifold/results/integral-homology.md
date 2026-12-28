---
name: Integral homology in even degrees
order: 3
status: lean
lean: TopologyByExample.TriangleGroups.PairedPlanes.homology
---
## Statement

All integral homology groups of $M$ are torsion-free, and
$$
H_1(M;\mathbb Z)=H_3(M;\mathbb Z)=0,\qquad
H_4(M;\mathbb Z)\cong\mathbb Z,\qquad
H_k(M;\mathbb Z)=0\quad(k>4).
$$

## Proof

The space is [path connected](../path-connected.md) and
[aspherical](../aspherical.md). Its
[perfect fundamental group](fundamental-group.md) projects to
the two triangle groups by even words and has finitely many orbits
on pairs of chambers. No nonidentity element projects to conjugates
of powers of vertex rotations in both factors, by the coprimality and order
argument for the [covering](covering.md). The
[homology theorem for products of triangle tilings](../../../theorems/triangle-product-homology.md)
applies. $\blacksquare$
