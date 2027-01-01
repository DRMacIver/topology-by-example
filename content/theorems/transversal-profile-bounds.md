---
name: 'Sharp bounds for the number of joint profiles'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.sharp_bounds
---
## Statement

As $x$ ranges over points of topological spaces, between nine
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
are exactly nine.

## Proof

The [nine constructions](transversal-nine-profiles.md) give the
lower bound. The chain and the two factorisations are necessary in
ZFC by the [criterion for joint profiles](transversal-profile-criterion.md).
They allow at most [eleven assignments](transversal-eleven-profiles.md),
all realised under [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).

Under the Laver principles
[$\alpha_2$ implies $\alpha_1$](laver-alpha-2-implies-alpha-1.md).
Thus both indicators in the [counting formula](transversal-spectrum.md)
vanish, leaving exactly the nine unconditional profiles. $\blacksquare$
