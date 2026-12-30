---
name: 'A midpoint section with a point fixed by every homeomorphism'
kind: general
axioms: [exists-luzin-set]
concerns:
  properties: [homeomorphism-fixed-point-property, fixed-point-property]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.common_fixed
---
## Statement

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md).
There are an open $U\subseteq(-1,1)$ and an uncountable $E\subseteq U$
satisfying the [Luzin condition](luzin-resolution-sites.md) such that

* every nonempty open subset of $U$ meets $E$ in uncountably many points,
* the [subspace $S(X_E)$ of singleton components](luzin-resolution-prescribe.md)
  in the [resolved prism](resolved-prism.md) $X_E$ is homeomorphic to the
  [countable ordinal interval of infinite rank](../spaces/countable-infinite-rank-ordinal/index.md),
* some point of the [midpoint section](resolved-prism-midpoint-section.md)
  $M_E$ is fixed by every autohomeomorphism of $M_E$.

## Proof

The interval is countable, compact and metrizable, so it has a nowhere
dense copy in $(-1,1)$. The construction in the
[prescription theorem](luzin-resolution-prescribe.md) for this copy
gives $U$ and $E$ with the first two properties.

The set of points without second countable neighbourhoods is
intrinsic. So is the subspace of those points forming singleton
components of that set. By the
[description for the midpoint section](resolved-prism-midpoint-orbits.md),
this subspace is a copy of the
[countable ordinal interval of infinite rank](../spaces/countable-infinite-rank-ordinal/index.md).

Recall that the right endpoint of that interval is the supremum of
the first points $a_n$ surviving the $n$-th Cantor–Bendixson derivative
of $\omega_1$. In the interval itself, each finite derivative is
closed and nonempty. These decreasing sets have a common point by
compactness. Such a point survives each finite derivative of
$\omega_1$ as well. Indeed continuous injections preserve membership
in finite derivatives, by induction using the accumulation-point
definition. The common point therefore lies above or at each $a_n$.
This singles out the right endpoint. Every homeomorphism preserves
the finite derivatives, hence fixes this point.
$\blacksquare$
