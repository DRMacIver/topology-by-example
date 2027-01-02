---
name: 'Every critical ordinal in the first $\alpha$-gap can be realised'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Overlap.realize_level
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Put
$$
\Gamma=\{\omega^\xi:0<\xi<\omega_1\}\cup\{\omega_1\}.
$$
For every $\kappa\in\Gamma$ there is a countable
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md) space with
[$\alpha_{1.5}$](../properties/alpha-1-5.md) and without
[$\alpha_1$](../properties/alpha-1.md), whose
[countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
At some point its [critical ordinal](alpha-incidence-critical.md)
is $\kappa$, and every
[incidence test of rank below $\kappa$](alpha-incidence-addition.md)
holds at every point.

## Proof

*Countable levels.* For $\kappa=\omega^\xi$ with $0<\xi<\omega_1$
use the construction in the proof of the
[first failure theorem](alpha-incidence-spectrum.md). At $\xi=1$
all finite levels work everywhere by $\alpha_{1.5}$ and
[addition](alpha-incidence-addition.md). For $\xi>1$ the
[construction for $\omega\cdot\lambda$](alpha-incidence-scale.md)
ensures all lower ranks at every point. In both cases failure at
$\kappa$ implies failure of $\alpha_1$ at the same point.

*The endpoint.* Use the
[example with compact-incidence selection but without $\alpha_1$](alpha-incidence-compact-not-one.md).
Every countable rank works at every point by the
[countable rank criterion](alpha-incidence-all-countable.md).
At a point failing $\alpha_1$, the critical ordinal is therefore
$\omega_1$. $\blacksquare$
