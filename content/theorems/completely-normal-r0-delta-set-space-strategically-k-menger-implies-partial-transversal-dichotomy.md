---
name: 'The partial transversal dichotomy in completely normal $R_0$ $\Delta$-spaces with a $k$-Menger strategy'
kind: implication
hypotheses: [completely-normal, r0, delta-set-space, strategically-k-menger]
conclusion: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.Transversal.partial_of_delta
---
## Statement

A [completely normal](../properties/completely-normal.md)
[$R_0$](../properties/r0.md) [$\Delta$-space](../properties/delta-set-space.md)
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Compact subspaces inherit [complete normality](subspace-completely-normal.md)
and [$R_0$](subspace-r0.md). They inherit the $\Delta$ property too.
Apply it to the decreasing subsets viewed in the ambient space and
restrict the resulting open supersets. Each compact subspace has
[pointwise countable type](../properties/pointwise-countable-type.md)
by using the whole compactum at every point. Thus each has
[$\alpha_3$](completely-normal-r0-delta-set-space-pointwise-countable-type-alpha-3.md),
which [implies the partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md).

The space is regular. Indeed, the closure of a point is disjoint
from any closed set missing the point by $R_0$, and normality
separates these closed sets. Now use the
[compact tests for the game](transversal-game-regular.md) and the
[partial subspace test](transversal-partial-subspaces.md). $\blacksquare$
