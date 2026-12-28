---
name: Hereditary paracompactness of compact submaximal spaces
kind: implication
hypotheses: [compact, submaximal]
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.SubmaximalSpace.hereditarilyParacompact
---
## Statement

Every [compact](../properties/compact.md)
[submaximal](../properties/submaximal.md) space is
[hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

There are only [finitely many nonisolated points](submaximal-compact-nonisolated.md),
so the same holds in any subspace. Given an open cover of a subspace,
choose finitely many members to cover its nonisolated points.
Add the open singletons of all points still uncovered. This open
refinement is locally finite, since the union of the chosen members
misses every added singleton and each remaining point is isolated. $\blacksquare$
