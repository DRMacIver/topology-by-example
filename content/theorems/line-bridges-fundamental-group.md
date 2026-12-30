---
name: 'Free fundamental groups from rows of bridges'
kind: general
concerns:
  properties: [aspherical, abelian-fundamental-group, finitely-generated-fundamental-group, trivial-first-homology, finitely-generated-homology]
status: lean
lean: TopologyByExample.LineBridges.Rows.calculation
---
## Statement

In the [construction by rows of bridges](line-bridges-constant.md)
assume the old space $Y$ is
[contractible](../properties/contractible.md). At any basepoint
the fundamental group of the enlarged space is free on the set
of bridges $I\times\mathbb N$. The first integral homology
group is free abelian on the same set. Singular homology with
coefficients in any commutative ring vanishes in degrees at
least two.

If $Y$ is also [locally path connected](../properties/locally-path-connected.md),
all higher homotopy groups vanish. There is no density assumption
on the rows.

## Proof

Start with the open copy of $Y$. For each bridge choose a short
open interval chart about it, small enough that the two sides
lie in disjoint neighbourhoods of the two marks in $Y$. Well-order
the bridges and add the corresponding charts in this order.
Each chart adds exactly one new point, the bridge itself.
Its intersection with everything covered so far consists of
the two open intervals on either side of the bridge, both
lying in the first chart.

Thus the [free group theorem](free-groups-two-sided-overlaps.md)
and [first homology formula](first-homology-two-sided-overlaps.md)
apply with one generator per bridge. The same cover gives
[vanishing of higher homology](homology-two-sided-overlaps.md).
When $Y$ is locally path connected, so is the enlarged space
because the other charts are open intervals. We can then use the
[asphericity theorem](aspherical-two-sided-overlaps.md).
$\blacksquare$
