---
name: 'Hereditarily realcompact strategically $k$-Menger spaces satisfy the partial transversal dichotomy'
kind: implication
hypotheses: [hereditarily-realcompact, strategically-k-menger]
conclusion: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.Transversal.partial_of_realcompact
---
## Statement

Every [hereditarily realcompact](../properties/hereditarily-realcompact.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md) space
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Each compact subspace is hereditarily realcompact and has
[pointwise countable type](../properties/pointwise-countable-type.md),
since the whole subspace is compact and has a one-element outer base
in itself. Hence each such subspace has
[$\alpha_3$](hereditarily-realcompact-pointwise-countable-type-alpha-3.md)
and satisfies the [partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md).

The ambient space is [realcompact](hereditarily-realcompact-implies-realcompact.md)
and hence [completely regular](realcompact-implies-completely-regular.md)
and [regular](completely-regular-implies-regular.md). Its compact subspaces
[cover convergence on countable sets](transversal-game-regular.md).
The [partial subspace test](transversal-partial-subspaces.md) gives
the result. $\blacksquare$
