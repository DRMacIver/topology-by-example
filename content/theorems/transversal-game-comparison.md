---
name: 'Comparing two sufficient conditions for the partial transversal dichotomy'
kind: general
concerns:
  properties: [hereditarily-paracompact, k-omega-3-space, hereditarily-realcompact, strategically-k-menger, below-measurable, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.comparison_iff
---
## Statement

Consider two sufficient conditions for the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

1. The space is [hereditarily paracompact](../properties/hereditarily-paracompact.md)
   and [$k_{\omega,3}$](../properties/k-omega-3-space.md).
2. It is [hereditarily realcompact](../properties/hereditarily-realcompact.md)
   and [strategically $k$-Menger](../properties/strategically-k-menger.md).

The first implies the second for all spaces if and only if
[there are no measurable cardinals](../axioms/no-measurable-cardinals.md).

## Proof

The [cardinality criterion](transversal-game-cardinality.md)
shows that the first condition gives the strategy and Hausdorffness,
so it [suffices for the dichotomy](r1-hereditarily-paracompact-game-partial-transversal.md).
The [second condition also suffices](hereditarily-realcompact-strategically-k-menger-implies-partial-transversal-dichotomy.md).

By the same criterion, in the absence of measurable cardinals
the first condition gives the second. Conversely, suppose this
implication holds universally. For any set $Y$, adjoin a disjoint
countably infinite set and take the
[one-point compactification](../operators/one-point-compactification.md)
of the resulting discrete space. This [Fort space](../families/fort-spaces/index.md)
is compact Hausdorff, so a constant compact exhaustion works.
It is almost discrete, hence
[hereditarily paracompact](almost-discrete-implies-hereditarily-paracompact.md).
The implication and the criterion give the cardinal bound for the
compactification, hence also for its subset $Y$. $\blacksquare$
