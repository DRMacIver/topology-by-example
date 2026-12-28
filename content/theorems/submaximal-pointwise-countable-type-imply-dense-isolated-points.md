---
name: Dense isolated points in submaximal spaces of pointwise countable type
kind: implication
hypotheses: [submaximal, pointwise-countable-type]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SubmaximalSpace.denseIsolated_of_pointwise
---
## Statement

Every [submaximal](../properties/submaximal.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [dense isolated points](../properties/dense-isolated-points.md).

## Proof

Every nonempty open set meets a compact set of countable character,
since we may choose such a compact set through any of its points.
It therefore [contains an isolated point](submaximal-compact-character-isolated.md).
$\blacksquare$
