---
name: Fundamental group and higher groups of the surface
status: lean
lean: TopologyByExample.ChartLoops.Rudin.Original.calculation
order: 4
---
## Statement

At every basepoint of [the surface](../index.md), the fundamental
group is free of rank $\mathfrak c$. First integral homology is free
abelian of rank $\mathfrak c$. All higher homotopy groups and all
higher singular homology groups with coefficients in any commutative
ring vanish.

## Proof

Start with the upper square $A$. Add the images $U_a$ of the charts
$f_a$ for $a\in J$, in a well-order in which the charts used in
constructing $f_a$ precede it. Such an order exists because each
copying step uses only earlier charts.

The central fibre of $f_a$ consists of the points $(a,-y)$ with
$y\in J$. No earlier chart can contain any of these points.
Indeed, every lower point of a chart either lies on its central
fibre or comes from a chart it copied. Hence the index of that
point's own central chart never exceeds the index of the given
chart. Every point of $U_a$ outside the central fibre is already
present, either in $A$ or in a copied chart.

Thus the overlap of $U_a$ with the preceding union consists exactly
of the images of the two rectangles
$$
(0,a)\times J,\qquad (a,1)\times J.
$$
Both are open and contractible. Both meet $A$ since the set of
abscissae whose fibres map into the lower part is countable.
The initial square and all charts are contractible as well.

The [free group calculation for this cover](../../../theorems/free-groups-two-sided-overlaps.md)
gives a free generator for each $a\in J$. The
[first homology calculation](../../../theorems/first-homology-two-sided-overlaps.md)
gives the same indexing set for a free abelian basis. The
[higher homology groups vanish](../../../theorems/homology-two-sided-overlaps.md).
Since the charts are open squares, the surface is locally path
connected, so the [asphericity theorem for this cover](../../../theorems/aspherical-two-sided-overlaps.md)
gives vanishing of all higher homotopy groups. $\blacksquare$
