---
name: Sequential compactness in countably compact pseudoradial spaces
kind: implication
hypotheses: [pseudoradial, countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.RadialMore.Pseudo.seqCompactSpace
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[pseudoradial](../properties/pseudoradial.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $(x_n)$ be a sequence. Countable compactness gives a cluster point
$p$ by intersecting the closures of its tails. Apply the
[subsequence theorem for pseudoradial spaces](pseudoradial-cluster-subsequence.md)
with the whole space as the open set. $\blacksquare$
