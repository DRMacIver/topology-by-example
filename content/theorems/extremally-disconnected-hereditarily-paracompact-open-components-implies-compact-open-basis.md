---
name: Compact open bases from open components and hereditary paracompactness under extremal disconnectedness
kind: implication
hypotheses: [extremally-disconnected, hereditarily-paracompact, open-components]
conclusion: compact-open-basis
status: lean
lean: TopologyByExample.StoneComponents.compact_open
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space with [open components](../properties/open-components.md)
has a [basis of compact open sets](../properties/compact-open-basis.md).

## Proof

All points of a connected component belong to exactly the same clopen
sets, since otherwise a clopen set and its complement would separate
the component. By the [coherence proof](extremally-disconnected-hereditarily-paracompact-implies-coherent.md),
every subset of such a class is compact. Intersecting an open
neighbourhood of a point with its open component therefore produces
a compact open neighbourhood contained in the original one.
$\blacksquare$
