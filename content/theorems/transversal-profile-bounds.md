---
name: 'Bounds for the number of joint profiles'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.count_bounds
---
## Statement

As $x$ ranges over points of topological spaces, between eight
and eleven distinct joint truth assignments occur for
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md),
the [full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies at $x$.

Under the [Laver principles](../axioms/laver-principles.md) there
are at most nine.

The case with $\alpha_4$ and the full dichotomy but without
$\alpha_3$ also occurs when
[$\mathfrak b=\mathfrak c$](transversal-sliced-bounding.md),
more generally when
[$\mathfrak d=\mathfrak c$](transversal-sliced-continuum.md), or when
[$\mathfrak a<\mathfrak d$](transversal-sliced-dominating.md).

## Proof

The [eight constructions](transversal-eight-profiles.md) give the
lower bound. The chain and the two factorisations are necessary in
ZFC by the [criterion for joint profiles](transversal-profile-criterion.md).
They allow at most [eleven assignments](transversal-eleven-profiles.md).

The Laver principles give
[$\alpha_2\Rightarrow\alpha_1$](laver-alpha-2-implies-alpha-1.md)
for spaces. This holds at single points too, by the
[countable representation of local $\alpha$-properties](alpha-countable-profile.md).
It excludes the two assignments with $\alpha_2$ and without
$\alpha_1$. This leaves the eight constructions and at most one
further case, with $\alpha_4$ and the full dichotomy but without
$\alpha_3$. $\blacksquare$
