---
name: 'Every homeomorphism of the chosen midpoint section fixes the same point'
kind: general
axioms: [exists-luzin-set]
concerns:
  properties: [homeomorphism-fixed-point-property, fixed-point-property]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.homeomorphism_fixed
---
## Statement

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md).
Use the sites chosen for the [infinite orbit example](luzin-resolution-orbits.md).
There is a point of its midpoint section fixed by every
autohomeomorphism.

## Proof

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
