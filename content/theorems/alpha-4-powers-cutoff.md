---
name: 'Every first failure of $\alpha_4$ from two to the continuum'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.realize_cutoff
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
For every cardinal $\kappa$ with $2\le\kappa\le\mathfrak c$ there
is a countable [Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
space $X$ failing [$\alpha_3$](../properties/alpha-3.md) with the
following properties for every set $J$.

* $X^J$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
  $|J|<\kappa$.
* $X^J$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $J$ is countable.
* Each of [sequentiality](../properties/sequential.md), the
  [Fréchet–Urysohn property](../properties/frechet-urysohn.md) and
  the strong Fréchet–Urysohn property holds in $X^J$ if and only
  if $J$ is countable and $|J|<\kappa$.

## Proof

Take a set $V$ of size $\kappa$ and let $\mathcal K$ consist of
all proper subsets of $V$. Since $\kappa\ge 2$, this family contains
the empty set and every singleton. It is closed under subsets.
Apply the [theorem on choices of vertices](alpha-4-branch-families.md)
and use $X=X_V$.

*Powers below $\kappa$.* A choice of one vertex for each coordinate
of $X^J$ is a function $J\to V$. When $|J|<\kappa$ every such
function has proper range, so the family is compatible. Since
$|J|<\mathfrak c$, this gives $\alpha_4$ and in the countable case
all three sequential properties.

*Powers from $\kappa$ onwards.* When $|J|\ge\kappa$, choose a
surjection $J\to V$ by mapping a subset of size $\kappa$ bijectively
onto $V$ and assigning the remaining indices any fixed value in $V$.
This choice witnesses incompatibility, so $\alpha_4$ and all three
sequential properties fail.

The criterion for countable strong fan tightness is independent of
compatibility, and the uncountable powers always fail sequentiality
by the same theorem. $\blacksquare$

In particular $\kappa$ can be any integer at least two, or $\aleph_0$
for [failure first in the countable power](alpha-4-finite-powers.md).
Taking $\kappa=\mathfrak c$ attains the
[upper bound for the first failure](alpha-4-first-failure.md) since
[$\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md)
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md).
