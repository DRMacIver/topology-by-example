---
name: 'Uniform area and length bounds over invariant subcontinua'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Displacement.invariant_bounds
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
and let $f:K\to K$ be continuous without fixed points. Suppose the
[displacement data](planar-displacement-scale.md) $a,R_0,A$ exist.
For $S\subseteq K$ write $U_r(S)$ for its open $r$-neighbourhood,
$|B|$ for planar area and $\mathcal H^1$ for one-dimensional
Hausdorff measure.

There are $c,R>0$ with the following property. Let $S\subseteq K$
be any nonempty subcontinuum with $f(S)\subseteq S$. Let $(r_i)$
be [controlled](planar-area-per-scale.md) for $f|_S$, and take
$n\ge0$ with $r_i\le R$ for $i<n$. Then

- for every $0<\delta\le r_0$,
  $|U_\delta(S)\setminus S|\ge c\delta n$,
- every bounded open $V$ with $S\subseteq V$ and
  $\partial V\subseteq U_{r_0}(S)$ satisfies
  $\mathcal H^1(\partial V)\ge cn$.

## Proof

By [restriction](planar-invariant-displacement.md), $f|_S$
has data $a',R_0,A|_S$ with $a'\ge a$. The
[overlap argument](planar-overlap-obstruction.md) uses the
continuous argument of the displacement. It therefore applies to
$S$ even when the complement of $S$ is disconnected. All later
exterior arguments take place on a single connected component.

Take $R=R_0/2$. The [disc packing proof](planar-area-per-scale.md)
gives a contribution of at least $\pi a'\delta/24$ per scale
and the [radial projection proof](planar-length-per-scale.md)
gives at least $a'/2$ of length per scale. Thus
$c=\min(\pi a/24,a/2)$ works for every $S$. $\blacksquare$
