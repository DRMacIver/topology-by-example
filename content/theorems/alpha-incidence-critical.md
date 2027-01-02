---
name: 'A critical ordinal at every point failing $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1]
status: lean
lean: TopologyByExample.Alpha.Overlap.existsUnique_critical
---
## Statement

Let $x$ be a point at which [$\alpha_1$](../properties/alpha-1.md)
fails. Call $\kappa$ *critical at $x$* if either

* $\kappa$ is the least ordinal $\beta$ for which the
  [incidence rank test $H_\beta(x)$](alpha-incidence-addition.md) fails, or
* $\kappa=\omega_1$ and
  [compact-incidence selection](alpha-incidence-all-countable.md)
  holds at $x$.

There is a unique critical ordinal at $x$.

## Proof

When compact-incidence selection holds, every rank test $H_\beta(x)$ holds,
since every [ranked array has compact incidence](alpha-incidence-compact-rank.md).
Thus only the second clause applies.

When it fails, some [countable rank fails](alpha-incidence-all-countable.md).
Take the least such ordinal. It is the first failure among all
ordinals, and only the first clause applies. $\blacksquare$
