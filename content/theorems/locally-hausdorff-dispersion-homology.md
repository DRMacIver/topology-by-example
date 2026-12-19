---
name: Integral homology under local Hausdorffness and countable dispersion
kind: general
concerns:
  properties: [locally-hausdorff, has-countable-dispersion-set, torsion-free-homology]
status: lean
lean: TopologyByExample.MonotoneLight.homology_of_locallyHausdorff
---
## Statement

Let $X$ be a [locally Hausdorff](../properties/locally-hausdorff.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then all its integral homology groups are
[torsion-free](../properties/torsion-free-homology.md), and
$H_n(X;\mathbb Z)=0$ for every $n\ge 2$.

## Proof

Consider any continuous map from a compact first-countable Hausdorff space
to $X$. By [light factorisation](locally-hausdorff-light-factorisation.md),
it factors through a compact Hausdorff space $Y$ whose map to $X$ has
totally disconnected fibres. Points of $X$ are closed by local Hausdorffness.
Thus the countable dispersion set gives
[dimension at most one](light-map-countable-dispersion-dimension.md) for $Y$.
The [compact factorisation criterion](compact-test-curve-homology.md)
now gives both conclusions. $\blacksquare$
