---
name: 'The exact implication criterion for hereditary tests in the first $\alpha$-gap'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Overlap.comparison_iff
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
For a hereditary family $\mathcal R$ of finite subsets of
$\mathbb N$ containing $\varnothing$, its *profile* consists of
the ordinals in
$$
\Gamma=\{\omega^\xi:0<\xi<\omega_1\}\cup\{\omega_1\}
$$
at which it is [persistent](alpha-incidence-family-test.md).

For two such families $\mathcal R,\mathcal S$, the following
are equivalent.

* The [test for $\mathcal R$](alpha-incidence-labels.md) throughout
  a space implies the test for $\mathcal S$ throughout it, for
  every countable [Hausdorff](../properties/t2.md)
  [almost discrete](../properties/almost-discrete.md) space with
  [$\alpha_{1.5}$](../properties/alpha-1-5.md) and without
  [$\alpha_1$](../properties/alpha-1.md) whose
  [countable power](../operators/countable-power.md) is
  [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
* The profile of $\mathcal S$ is contained in that of $\mathcal R$.

## Proof

*Inclusion suffices.* This direction works without any extra axiom
at each $\alpha_{1.5}$ point $x$. If $x$ has $\alpha_1$ then both
tests hold. Otherwise its [critical ordinal](alpha-incidence-critical.md)
lies in $\Gamma$ by the
[restriction on first failures](alpha-incidence-first-rank.md).
If the $\mathcal S$ test fails there, $\mathcal S$ is persistent
at that ordinal. Thus $\mathcal R$ is persistent there as well.
The [critical ordinal criterion](alpha-incidence-family-test.md)
gives failure of the $\mathcal R$ test.

*An implication forces inclusion.* Suppose $\kappa$ belongs to
the profile of $\mathcal S$ but not that of $\mathcal R$. Take
the [example realising $\kappa$](alpha-incidence-critical-spectrum.md).
Its point of critical ordinal $\kappa$ fails the $\mathcal S$
test. At every point each incidence rank below $\kappa$ works.
Since $\mathcal R$ is not persistent at $\kappa$, an array with
allowed labels can be restricted to an infinite set of those
labels on which $\mathcal R$ has rank strictly below $\kappa$.
The [nerve theorem](alpha-incidence-nerve.md) gives the same bound
for this subarray. Hence the $\mathcal R$ test holds everywhere
in the example. $\blacksquare$
