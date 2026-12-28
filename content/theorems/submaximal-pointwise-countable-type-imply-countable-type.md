---
name: Submaximal spaces of pointwise countable type have countable type
kind: implication
hypotheses: [submaximal, pointwise-countable-type]
conclusion: countable-type
status: lean
lean: TopologyByExample.SubmaximalSpace.countableType
---
## Statement

Every [submaximal](../properties/submaximal.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
is of [countable type](../properties/countable-type.md).

## Proof

Let $K$ be compact. Only
[finitely many of its points](submaximal-compact-nonisolated.md)
are nonisolated in the whole space. For each of these choose
a compact set of countable character containing it. Let $L$ be
the union of the chosen sets.

Then $K\cup L$ is compact. It is also the union of $L$ and the
open set $I$ of points of $K$ isolated in the whole space.
A countable outer base for $K\cup L$ is obtained by taking
$I$ together with one open neighbourhood from each of the
finitely many chosen outer bases and forming their union.
Indeed, any open set containing $K\cup L$ contains one such
neighbourhood from each base. $\blacksquare$
