---
name: 'The compact curve test with $G_\delta$ points in the Kolmogorov quotient'
kind: general
concerns:
  properties: [dim-at-most-one, gdelta-points, aspherical, torsion-free-fundamental-group, torsion-free-homology]
status: lean
lean: TopologyByExample.CurveQuotientTests.gdelta_class
---
## Statement

Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md)
and its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has [$G_\delta$ points](../properties/gdelta-points.md). Then $X$ is
aspherical, its fundamental groups and integral homology groups are
torsion-free, and $H_j(X;\mathbb Z)=0$ for $j\ge 2$.

## Proof

The quotient [has dimension at most one](kolmogorov-quotient-dim-at-most-one.md).
Maps from compact metrizable spaces into it
[factor through compact metrizable spaces of dimension at most one](gdelta-dimension-one-factorisation.md).
Apply the [compact curve test](compact-curve-test-homotopy.md) to the
quotient. The conclusions pass back along the
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
$\blacksquare$
