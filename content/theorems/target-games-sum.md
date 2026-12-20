---
name: Simultaneous targets on a sum
kind: general
status: lean
lean: TopologyByExample.CoverGames.Rule.sum
concerns:
  properties: [k-menger, omega-menger, strategically-k-rothberger, k-lindelof]
  operators: [sum, product]
---
## Statement

Take $\mathcal T$ to mean all finite subsets or all compact subsets,
including the empty set, with the upper Vietoris topology.
With any [prescribed observations and response size](scheduled-upper-vietoris.md),
the second player has a winning target rule on the
[disjoint sum](../operators/sum.md) $X\sqcup Y$ exactly when the second
player has a winning ordinary point rule on
$\mathcal T(X)\times\mathcal T(Y)$.

## Proof

*From a pair of targets to a target of the sum.* Send $(K,L)$ to $K\sqcup L$.
This is a target since the summand inclusions are continuous and two
finite sets or two compact sets have a union of the same kind.

*From a target of the sum to a pair.* Take the two traces. They retain
the required property because the summands are closed. This is inverse
to the first operation even when a trace is empty. The containment
$K\sqcup L\subseteq U\sqcup V$ amounts to $K\subseteq U$ and
$L\subseteq V$, so basic boxes correspond to products of basic boxes.
The maps give a homeomorphism. Now use the
[upper Vietoris correspondence](scheduled-upper-vietoris.md), transporting
every offered open set and each response along the homeomorphism.
$\blacksquare$
