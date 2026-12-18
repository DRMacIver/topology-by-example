---
name: Artinian spaces are pseudocompact
kind: implication
hypotheses: [artinian]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.ArtinianSpace.pseudocompact
---
## Statement

Every [Artinian](../properties/artinian.md) space is
[pseudocompact](../properties/pseudocompact.md).

## Proof

A [finite cofinal set](artinian-subsets-have-finite-cofinal-sets.md)
is dense. Its image under any continuous real function is finite and
hence closed, so it contains the whole range. Thus the function is bounded. $\blacksquare$
