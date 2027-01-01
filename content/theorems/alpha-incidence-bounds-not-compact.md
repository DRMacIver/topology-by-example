---
name: 'All row bounds can work without compact-incidence selection'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Overlap.middle_separation
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a countable [Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md) space with
[$\alpha_{1.5}$](../properties/alpha-1-5.md) and without
[$\alpha_1$](../properties/alpha-1.md) whose
[countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

At every point $x$, every array of countably infinite sets
converging to $x$ with any [row bound](alpha-incidence-row-bounds.md)
admits a set converging to $x$ containing almost all of each of
infinitely many rows. Yet at some point this fails for an array
with [compact incidence](alpha-incidence-compact-rank.md).

## Proof

Apply the [parallel game construction](alpha-incidence-scale.md)
with $\lambda=\omega$. Then the test at rank $\omega$ succeeds
everywhere, but that at rank $\omega\cdot\omega$ fails at one point.
The first includes [every row bound](alpha-incidence-row-bounds.md)
and the second uses only [compact incidences](alpha-incidence-compact-rank.md).
$\blacksquare$
