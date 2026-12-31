---
name: 'Selection on $\omega$-bounded spaces with first countable compact subspaces'
kind: general
concerns:
  properties: [omega-bounded, first-countable, compact, alpha-1, countable-tightness, strictly-frechet-urysohn, sequentially-compact]
status: lean
lean: TopologyByExample.Alpha.omega_selection
---
## Statement

Suppose $X$ is [$\omega$-bounded](../properties/omega-bounded.md)
and every [compact](../properties/compact.md) subspace of $X$ is
[first countable](../properties/first-countable.md). Then $X$ has
[$\alpha_1$](../properties/alpha-1.md) and is
[sequentially compact](../properties/sequentially-compact.md).
With [countable tightness](../properties/countable-tightness.md), $X$
is also [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Each closed separable subspace is the closure of a countable subset
of $X$, hence compact. The [closed separable subspace
test](alpha-countable-closure-selection.md) gives the two selection
principles. A sequence has compact first countable range closure.
The closures there of its successive tails have a common point.
Choose a subsequence tending to that point using a decreasing local
base. $\blacksquare$
