---
name: Torsion in fundamental groups tested on compact supports
kind: general
concerns:
  properties: [collectionwise-hausdorff, pseudonormal, dim-at-most-one, has-countable-dispersion-set, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.CompactCurveTests.torsionFree
---
## Statement

Let $X$ be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
or [pseudonormal](../properties/pseudonormal.md). Suppose every point
specialises to a closed point and $X$ either has
[dimension at most one](../properties/dim-at-most-one.md) or admits a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Suppose the $n$th power of a based loop contracts, where $n>0$.
Map the disjoint union of the circle and a cylinder to $X$ by the
loop and a contraction of its $n$th power. The domain is compact and
first countable. By the [compact support argument](compact-curves-aspherical.md)
the closure of the image is homotopy equivalent to a Hausdorff space
of dimension at most one.

The fundamental groups of this closure are therefore
[torsion-free](weak-hausdorff-dimension-one-torsion-free.md).
The original loop already contracts there, hence in $X$. $\blacksquare$
