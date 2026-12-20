---
name: A weight bound for countable-dimensional sequential hereditarily separable spaces
kind: implication
hypotheses: [sequential, countable-dimensional, hereditarily-separable]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.sequential_weight
lean_proof: "@TopologyByExample.SpreadDimension.sequential_weight X t h1 h2 h3"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[sequential](../properties/sequential.md)
[hereditarily separable](../properties/hereditarily-separable.md)
space has [weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

The space has [countable spread](hereditarily-separable-implies-countable-spread.md),
so its [Kolmogorov quotient has size at most the continuum](countable-dimensional-sequential-spread-quotient.md).
Choosing one point of each class of indistinguishable points embeds
the quotient as a subspace. Thus the quotient is hereditarily separable
and has [weight at most the continuum](hereditarily-separable-cardinality-at-most-c-weight-at-most-c.md).
Every open set is a union of whole classes, so the preimages of a
basis for the quotient form a basis for the original space.
$\blacksquare$
