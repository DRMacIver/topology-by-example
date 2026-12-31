---
name: 'Radial groups of pointwise countable type are first countable'
kind: implication
hypotheses: [admits-topological-group-structure, pointwise-countable-type, radial]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.CompactGroup.first_countable
lean_proof: "@TopologyByExample.Alpha.CompactGroup.first_countable X t h1 h2 (Or.inl h3)"
---
## Statement

Every [radial](../properties/radial.md)
[topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
is [first countable](../properties/first-countable.md).

## Proof

Take a [compact subgroup $K$ of countable outer character](group-compact-subgroup-countable-character.md).
Its [Kolmogorov quotient](compact-group-dyadic-reflection.md) is dyadic
and embeds in the group. It is radial, since a transfinite sequence in
a subset converging to a point of the subspace still converges there.
It is therefore [metrizable](dyadic-radial-implies-metrizable.md) and,
by compactness, second countable. The quotient has the same weight as
$K$, so the [character bound](group-character-from-subgroup.md) gives
countable character for the group. $\blacksquare$
