---
name: 'The first incidence failure at an $\alpha_{1.5}$ point is a positive countable power of $\omega$'
kind: general
concerns:
  properties: [alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Overlap.FirstFailure.exponent
---
## Statement

Suppose $x$ has [$\alpha_{1.5}$](../properties/alpha-1-5.md).
If $\kappa$ is the first ordinal at which
[cofinite selection by incidence rank](alpha-incidence-addition.md)
fails at $x$, then $\kappa=\omega^\xi$ for some $0<\xi<\omega_1$.

## Proof

Rank one allows only disjoint rows, since two occurrences of a
point would have to give two strictly decreasing ordinals below one.
Conversely the constant zero ranking works on a disjoint array.
Thus $H_1(x)$ holds. Indeed any convergent set witnessing a
selection may be intersected with the union of the rows to obtain
a countably infinite witness. Rank zero admits no array of nonempty
rows. The [addition theorem](alpha-incidence-addition.md) now gives
all finite ranks.

Every array of any ordinal rank has
[compact incidence and hence some countable rank](alpha-incidence-compact-rank.md).
Applying this to a failing array shows that $\kappa<\omega_1$.
Since each positive rank gives the
[test at its leading power of $\omega$](alpha-incidence-leading-power.md),
minimality forces $\kappa$ to be that power. Its exponent $\xi$
is positive since $\kappa$ is infinite, and is countable since
$\xi\le\omega^\xi$. $\blacksquare$
