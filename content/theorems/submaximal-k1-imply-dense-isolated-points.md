---
name: 'Submaximal $k_1$-spaces have dense isolated points'
kind: implication
hypotheses: [k1-space, submaximal]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SubmaximalSpace.denseIsolated_of_k1
---
## Statement

A [submaximal](../properties/submaximal.md)
[$k_1$-space](../properties/k1-space.md) has
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

Each subset of the nonisolated part meets each compact set in a
[finite set](submaximal-compact-nonisolated.md) of closed points,
hence in a closed set. Thus every such subset is closed by $k_1$.
If a nonempty open set consisted of nonisolated points, removing any
one point from it would leave a closed set. The removed singleton
would then be open, a contradiction. $\blacksquare$
