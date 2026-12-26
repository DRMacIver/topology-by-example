---
name: Strong fan tightness of a factor of a Fréchet–Urysohn product
kind: transfer
operator: product
clauses:
  - [~result.frechet-urysohn, arg2.alexandrov, arg1.countable-strong-fan-tightness]
  - [~result.frechet-urysohn, arg1.alexandrov, arg2.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.FanTightness.strong_of_frechet_prod
lean_proof: >-
  ⟨fun h ↦ or_iff_not_imp_left.mpr fun hY ↦ by have := h; exact TopologyByExample.FanTightness.strong_of_frechet_prod hY,
   fun h ↦ or_iff_not_imp_left.mpr fun hX ↦ by have := h; exact TopologyByExample.FanTightness.strong_of_frechet_prod_left hX⟩
---
## Statement

If $X\times Y$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
and $Y$ is not [Alexandrov](../properties/alexandrov.md), then $X$
has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).
The same holds with the factors exchanged.

## Proof

Fix $x\in X$ and sets $A_n\subseteq X$ with $x\in\overline{A_n}$.
As a subspace of the product, $Y$ is Fréchet–Urysohn. Some union
of closed subsets of $Y$ fails to be closed. Take a sequence $y_n$
in that union converging to a point $y$ outside it. Each $y_n$
belongs to a closed set missing $y$, so $y\notin\overline{\{y_n\}}$.

The point $(x,y)$ lies in the closure of
$\bigcup_n A_n\times\{y_n\}$. Take a sequence from this union converging
to $(x,y)$ and choose an index for each term. Each index occurs only
finitely often, since the second coordinates converge to $y$.
Pass to a subsequence with distinct indices. Its first coordinates
converge to $x$ and give a choice from each of the corresponding
$A_n$. Fill in the other choices arbitrarily. $\blacksquare$
