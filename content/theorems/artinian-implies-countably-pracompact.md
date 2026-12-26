---
name: 'Artinian spaces are countably pracompact'
kind: implication
hypotheses: [artinian]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.ArtinianSpace.countablyPracompact
---
## Statement

Every [Artinian](../properties/artinian.md) space is
[countably pracompact](../properties/countably-pracompact.md).

## Proof

An Artinian space has a [finite dense set](artinian-implies-hereditarily-separable.md).
This set is compact, so it [witnesses countable pracompactness](dense-compact-implies-countably-pracompact.md). $\blacksquare$
