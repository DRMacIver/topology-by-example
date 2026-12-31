---
name: 'Completely normal groups of pointwise countable type are first countable'
kind: implication
hypotheses: [admits-topological-group-structure, pointwise-countable-type, completely-normal]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.CompactGroup.first_countable
lean_proof: "@TopologyByExample.Alpha.CompactGroup.first_countable X t h1 h2 (Or.inr h3)"
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
is [first countable](../properties/first-countable.md).

## Proof

Take a [compact subgroup $K$ of countable outer character](group-compact-subgroup-countable-character.md).
Its [Kolmogorov quotient](compact-group-dyadic-reflection.md) embeds in
the group, so it inherits complete normality. Being dyadic, it is
[metrizable](dyadic-completely-normal-implies-metrizable.md) and hence
second countable by compactness. Its weight equals that of $K$.
The [character bound](group-character-from-subgroup.md) therefore gives
countable character for the group. $\blacksquare$
