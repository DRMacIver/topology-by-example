---
name: 'The exact spectrum of the first incidence failure in the first $\alpha$-gap'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Overlap.spectrum
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
For an ordinal $\kappa$ the following are equivalent.

* There is a countable [Hausdorff](../properties/t2.md)
  [almost discrete](../properties/almost-discrete.md) space with
  [$\alpha_{1.5}$](../properties/alpha-1-5.md) and without
  [$\alpha_1$](../properties/alpha-1.md) whose
  [countable power](../operators/countable-power.md) is
  [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md),
  and a point $x$ in it where $\kappa$ is the first failing
  [incidence rank](alpha-incidence-addition.md).
* $\kappa=\omega^\xi$ for some $0<\xi<\omega_1$.

## Proof

*Realising each power.* If $\xi=1$, take the
[example defeating every divergent row bound](alpha-incidence-all-bounds-fail.md).
In particular the bound $g(n)=n+1$ fails at its distinguished
point. Since arrays with row bounds have
[rank at most $\omega$](alpha-incidence-row-bounds.md), $H_\omega$
fails there. Every finite rank works by
[addition](alpha-incidence-addition.md), starting with the
disjoint test $H_1$.

For $\xi>1$, write $\xi=1+\eta$ with $\eta>0$. Put
$\lambda=\omega^\eta$. This is infinite, countable and
[additively indecomposable](alpha-incidence-game-cost.md).
Now $\omega^\xi=\omega\cdot\lambda$, so the
[parallel game construction](alpha-incidence-scale.md) gives
all the stated properties, with all smaller ranks working at
every point.

*Restricting the possible failures.* The
[necessary condition at any $\alpha_{1.5}$ point](alpha-incidence-first-rank.md)
gives the second assertion without any additional axiom.
$\blacksquare$
