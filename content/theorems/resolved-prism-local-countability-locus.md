---
name: 'Locating the points with no second countable neighbourhood'
kind: general
concerns:
  properties: [locally-second-countable, second-countable]
status: lean
lean: TopologyByExample.LuzinResolution.Components.locus_eq
---
## Statement

For a space $X$ write $L(X)$ for the points with no
[second countable](../properties/second-countable.md)
neighbourhood. Let $U\subseteq(-1,1)$ be open and let
$E\subseteq U$ satisfy the [Luzin condition](luzin-resolution-sites.md).
Suppose every nonempty open subset of $U$ meets $E$ in
uncountably many points.

In the [resolved prism](resolved-prism.md) $X_E$ the set $L(X_E)$
is exactly the inverse image of
$\{(t,0,0):t\in\overline U\}$ under the projection.

## Proof

By the [subspace criterion](resolved-prism-subspaces.md),
a point belongs to $L(X_E)$ precisely when every neighbourhood
meets uncountably many exceptional fibres. Points outside the
indicated inverse image have an open neighbourhood missing them all.

Delete any countable $C\subseteq E$. The set $E\setminus C$ is
still dense in $U$. The
[saturation lemma](resolved-prism-saturation.md)
puts every exceptional fibre in the closure of the union of the
remaining fibres, since $E\subseteq U$ and $U$ is open.
Each ordinary point of the axis above $\overline U$ also belongs to
this closure. Its neighbourhoods are determined by the
[base coordinates](resolved-prism.md), and $E\setminus C$ is dense
in $\overline U$. Thus no countable list can include all the
exceptional fibres met by a neighbourhood of any indicated point.
$\blacksquare$
