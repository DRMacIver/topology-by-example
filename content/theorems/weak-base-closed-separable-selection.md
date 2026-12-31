---
name: 'Selection from weak bases on closed separable subspaces'
kind: general
concerns:
  properties: [weakly-first-countable, separable, locally-countable, alpha-4, alpha-1, countable-fan-tightness, strictly-frechet-urysohn]
status: lean
lean: TopologyByExample.RadialMore.Weak.of_closed_nonisolated
---
## Statement

Let $X$ be [weakly first countable](../properties/weakly-first-countable.md).
Suppose that in each closed [separable](../properties/separable.md)
subspace the nonisolated points form a [locally countable](../properties/locally-countable.md)
subspace. Then [$\alpha_4$](../properties/alpha-4.md) implies
[$\alpha_1$](../properties/alpha-1.md), and
[countable fan tightness](../properties/countable-fan-tightness.md)
implies [strict Fréchet–Urysohn selection](../properties/strictly-frechet-urysohn.md).

## Proof

Fix a closed separable subspace $C$. Restrict the weak base to $C$ by
intersection. Indeed, if each $y\in U\subseteq C$ has a weak basic set
whose trace lies in $U$, then $U\cup(X\setminus C)$ is open by the weak
base criterion. The converse follows by taking traces of open sets.

Both hypotheses on selection pass to $C$. For $\alpha_4$ the witness
comes from the given converging sets, and for fan tightness all selected
points lie in $C$ and closure there is the trace of closure in $X$.

The [local countability result](weak-base-near-nonisolated-points.md)
therefore gives $\alpha_1$ on every such $C$ in the first case. This
[suffices for $\alpha_1$ on $X$](alpha-closed-separable-test.md).
In the second case the same result gives first countability on every
such $C$. Repeating a single row in the fan condition gives countable
tightness, so [selection on the closed separable subspaces](alpha-countable-closure-selection.md)
gives strict Fréchet–Urysohn selection on $X$. $\blacksquare$
