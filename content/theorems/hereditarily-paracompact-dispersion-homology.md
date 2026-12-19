---
name: Integral homology under hereditary paracompactness and countable dispersion
kind: general
concerns:
  properties: [hereditarily-paracompact, t1, has-countable-dispersion-set, torsion-free-homology]
status: lean
lean: TopologyByExample.MonotoneLight.homology_of_dispersion
---
## Statement

Let $X$ be a [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_1$](../properties/t1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $H_n(X;\mathbb Z)=0$ for $n\ge 2$ and all the integral homology
groups of $X$ are [torsion-free](../properties/torsion-free-homology.md).

## Proof

Every continuous map from a compact Hausdorff space to $X$ admits
a [factorisation](hereditarily-paracompact-light-factorisation.md)
through a compact Hausdorff space $Y$ such that the map from $Y$ to $X$
has totally disconnected fibres. Consequently $Y$ has
[dimension at most one](light-map-countable-dispersion-dimension.md).
This applies in particular to compact first-countable Hausdorff domains,
so the [compact factorisation criterion](compact-test-curve-homology.md)
gives both conclusions. $\blacksquare$
