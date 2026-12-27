---
name: 'Artinian spaces are compact-bounded'
kind: implication
hypotheses: [artinian]
conclusion: compact-bounded
status: lean
lean: TopologyByExample.ArtinianSpace.compactBounded
---
## Statement

Every [Artinian](../properties/artinian.md) space is
[compact-bounded](../properties/compact-bounded.md).

## Proof

An Artinian space has a [finite dense set](artinian-implies-hereditarily-separable.md).
It is compact and meets every nonempty open set. $\blacksquare$
