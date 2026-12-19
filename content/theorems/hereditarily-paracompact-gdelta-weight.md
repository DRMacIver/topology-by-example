---
name: A weight bound for hereditarily paracompact spaces with $G_\delta$ points
kind: implication
hypotheses: [hereditarily-paracompact, countable-pi-character, gdelta-points, countable-chain-condition, cardinality-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.HereditarilyParacompactSpace.weight_of_gdelta
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md)
space with [countable $\pi$-character](../properties/countable-pi-character.md),
[$G_\delta$ points](../properties/gdelta-points.md),
the [countable chain condition](../properties/countable-chain-condition.md)
and [cardinality at most the continuum](../properties/cardinality-at-most-c.md)
has [weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

The $G_\delta$ point condition passes to every subspace by restricting
the open sets defining each singleton. Thus every Noetherian subspace
is [countable](noetherian-gdelta-points-countable.md). Apply the
[weight bound for spaces with countable Noetherian subspaces](hereditarily-paracompact-noetherian-weight.md).
$\blacksquare$
