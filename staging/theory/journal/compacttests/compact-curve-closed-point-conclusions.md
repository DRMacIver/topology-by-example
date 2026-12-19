---
name: "Homotopy and homology under countable separation at closed points"
kind: general
concerns:
  properties: [dim-at-most-one, has-countable-dispersion-set, collectionwise-hausdorff, pseudonormal, aspherical, torsion-free-fundamental-group, torsion-free-homology]
status: lean
lean: TopologyByExample.CurveTests.Separates.conclusion
---
## Statement

Suppose every point of $X$ has a [closed specialisation](closed-specialisations-countable-discrete.md) and each
closed point can be separated by disjoint open sets from any countable
closed discrete set missing it. Suppose also that [$\dim X\le1$](../properties/dim-at-most-one.md) or
$X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ is [aspherical](../properties/aspherical.md), has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md) and
[torsion-free integral homology](../properties/torsion-free-homology.md),
and $H_j(X;\mathbb Z)=0$ for $j\ge2$.

## Proof

[Moving to closed specialisations](compact-curve-closed-specialisations.md)
gives the [one-dimensional compact test](compact-curve-test-homotopy.md)
and hence all four conclusions.

The separation hypothesis in particular holds for
[pseudonormal](../properties/pseudonormal.md) spaces, since the
singleton is countable. For a
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space, adjoin the closed point to the closed discrete set. This union
is closed discrete. Expand its points to pairwise disjoint open sets
and use the neighbourhood of the given point and the union of the
others. $\blacksquare$
