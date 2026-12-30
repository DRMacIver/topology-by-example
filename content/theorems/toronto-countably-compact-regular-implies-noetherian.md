---
name: 'Regular countably compact Toronto spaces are Noetherian'
kind: implication
hypotheses: [toronto, countably-compact, regular]
conclusion: noetherian
status: lean
lean: TopologyByExample.HalfLineBridges.Toronto.noetherian
---
## Statement

Every [regular](../properties/regular.md)
[countably compact](../properties/countably-compact.md)
[Toronto space](../properties/toronto.md) is
[Noetherian](../properties/noetherian.md).

## Proof

Finite spaces are Noetherian and
[the case without isolated points](toronto-no-isolated-countably-compact-implies-noetherian.md)
holds without regularity. Now let $X$ be infinite with an isolated
point. Each point has an
[open neighbourhood of cardinality less than $|X|$](toronto-isolated-small-neighbourhoods.md).
By regularity each such neighbourhood contains a closed neighbourhood
of the same point. Every subset of the latter is
[countably compact](toronto-small-closed-subsets-countably-compact.md),
so the [local test](locally-hereditarily-countably-compact-noetherian.md)
applies. $\blacksquare$
