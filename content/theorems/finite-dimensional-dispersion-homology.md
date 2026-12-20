---
name: Integral homology under finite dimension, symmetric specialisation and countable dispersion
kind: general
concerns:
  properties: [finite-dimensional, r0, has-countable-dispersion-set, torsion-free-homology]
status: lean
lean: TopologyByExample.MonotoneLight.homology_of_dimension
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Its integral homology groups are
[torsion-free](../properties/torsion-free-homology.md) and vanish in
every degree above one.

## Proof

The Kolmogorov quotient $Z$ of $X$ is $T_1$ by symmetry of specialisation.
It has the [same dimension](kolmogorov-quotient-covering-dimension.md)
and inherits a [countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md).

Every continuous map into $Z$ from a compact first-countable Hausdorff
space [factors](finite-dimensional-light-factorisation.md) through a
compact Hausdorff space $Y$ whose map to $Z$ has totally disconnected
fibres. Countable dispersion gives
[dimension at most one](light-map-countable-dispersion-dimension.md)
for $Y$. Thus the [compact factorisation criterion](compact-test-curve-homology.md)
gives both homology assertions for $Z$. They hold for $X$ as well, since
the quotient map is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
$\blacksquare$
