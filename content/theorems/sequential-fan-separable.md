---
name: 'Fréchet selection on closed separable subspaces'
kind: general
concerns:
  properties: [countable-fan-tightness, sequential, frechet-urysohn, separable]
status: lean
lean: TopologyByExample.FanTightness.frechet_of_separable
---
## Statement

In a space $X$ of [countable fan tightness](../properties/countable-fan-tightness.md)
it suffices to check the [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
on closed [separable](../properties/separable.md) subspaces.

## Proof

Given $x\in\overline A$, take a countable $B\subseteq A$ with
$x\in\overline B$ by [countable tightness](countable-fan-tightness-implies-countable-tightness.md).
The closed separable subspace $\overline B$ supplies the desired
sequence from $B$. $\blacksquare$
