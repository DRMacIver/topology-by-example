---
name: A weight bound for countable-dimensional hereditarily paracompact spaces
kind: implication
hypotheses: [hereditarily-paracompact, countable-pi-character, t0, countable-dimensional, countable-chain-condition, cardinality-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.HereditarilyParacompactSpace.weight_of_countableDimensional
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[countable-dimensional](../properties/countable-dimensional.md)
[$T_0$](../properties/t0.md) space with
[countable $\pi$-character](../properties/countable-pi-character.md),
the [countable chain condition](../properties/countable-chain-condition.md)
and [cardinality at most the continuum](../properties/cardinality-at-most-c.md)
has [weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

Every subspace is $T_0$ and countable-dimensional, by restricting
the countable cover by zero-dimensional subspaces. Each Noetherian
subspace is therefore
[countable](t0-countable-dimensional-noetherian-implies-countable.md).
The [weight bound for spaces with countable Noetherian subspaces](hereditarily-paracompact-noetherian-weight.md)
now applies. $\blacksquare$
