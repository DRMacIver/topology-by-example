---
name: Locally relatively compact Artinian spaces are compact
kind: implication
hypotheses: [artinian, locally-relatively-compact]
conclusion: compact
status: lean
lean: TopologyByExample.ArtinianSpace.compact_of_locallyRelativelyCompact
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[Artinian](../properties/artinian.md) space is compact.

## Proof

Choose a [finite dense subset](artinian-subsets-have-finite-cofinal-sets.md).
Each of its points has a neighbourhood with compact closure. These
finitely many closures have a closed union containing a dense subset,
so their union is the whole space. A finite union of compact sets is
compact. $\blacksquare$
