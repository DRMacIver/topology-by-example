---
name: "Closed countable sets and countable pracompactness"
kind: implication
hypotheses: [countably-pracompact, countable-sets-closed]
conclusion: finite
status: lean
lean: TopologyByExample.CountablyPracompactSpace.finite
---
## Statement

A [countably pracompact](../properties/countably-pracompact.md) space
in which [countable sets are closed](../properties/countable-sets-closed.md)
is [finite](../properties/finite.md).

## Proof

Choose a dense set on which every sequence has a cluster point in
the space. If the set were infinite, take a sequence of distinct points
of it. For any point $x$ the range of the sequence with $x$ removed
is closed. Its complement is a neighbourhood of $x$ containing at most
one term, so $x$ is not a cluster point. The dense set must be finite,
hence closed, and therefore the whole space. $\blacksquare$
