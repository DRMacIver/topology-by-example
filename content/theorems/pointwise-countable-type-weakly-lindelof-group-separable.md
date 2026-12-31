---
name: 'Weakly Lindelöf groups of pointwise countable type and weight at most the continuum are separable'
kind: implication
hypotheses: [admits-topological-group-structure, weakly-lindelof, weight-at-most-c, pointwise-countable-type]
conclusion: separable
status: lean
lean: TopologyByExample.Alpha.CompactGroup.separable_of_local
lean_proof: "@TopologyByExample.Alpha.CompactGroup.separable_of_local X t h1 h2 h3 h4"
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
and [weight at most the continuum](../properties/weight-at-most-c.md)
is [separable](../properties/separable.md).

## Proof

Take a [compact subgroup $K$ of countable outer character](group-compact-subgroup-countable-character.md).
Its weight is at most the continuum.
The [Kolmogorov quotient of $K$](compact-group-dyadic-reflection.md)
is dyadic of the same weight, hence
[separable](dyadic-weight-at-most-c-implies-separable.md).
It embeds densely in $K$, giving separability of $K$ and thus
[of the group](group-separable-subgroup-countable-character.md). $\blacksquare$
