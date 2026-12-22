---
name: Borel’s conjecture and the Pytkeev property of pointwise convergence
kind: general
concerns:
  operators: [pointwise-function-space]
  properties: [tychonoff-space, pytkeev, frechet-urysohn]
status: lean
axioms: [borel-conjecture]
lean: TopologyByExample.PointwiseFunctionSpace.frechet_of_pytkeev_of_borelConjecture
---
## Statement

Assume [Borel’s conjecture](../axioms/borel-conjecture.md).
If $X$ is [Tychonoff](../properties/tychonoff-space.md) and
$C_p(X)$ has the [Pytkeev property](../properties/pytkeev.md),
then $C_p(X)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The Pytkeev property gives [countable tightness](pytkeev-implies-countable-tightness.md)
of $C_p(X)$, so $X$ is
[$\omega$-Lindelöf](pointwise-function-space-reflects-omega-lindelof.md).
Every continuous real image of $X$ has
[strong measure zero](pointwise-pytkeev-strong-measure-zero.md),
so is countable by Borel’s conjecture.

Let $Y$ be a separable metrizable continuous image of $X$. Every
continuous real image of $Y$ is also one of $X$. Thus $Y$ is
[countable](countable-real-images-metrizable.md). Every open
$\omega$-cover of $Y$ contains a $\gamma$-cover. Indeed, exhaust $Y$
by increasing finite sets and choose a member covering each in turn.
Every point is in all but finitely many choices, and no member can
recur infinitely often since each misses a point.

The [criterion using separable metrizable images](gamma-separable-metrizable-images.md)
and [diagonal selection](gamma-cover-diagonal-selection.md) give
$S_1(\Omega,\Gamma)$ on $X$. Apply the
[Gerlits–Nagy theorem](gerlits-nagy-pointwise-functions.md).
$\blacksquare$
