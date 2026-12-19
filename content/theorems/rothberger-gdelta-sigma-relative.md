---
name: Countability of σ-relatively compact Rothberger spaces with countable pseudocharacter
kind: implication
hypotheses: [rothberger, gdelta-points, sigma-relatively-compact]
conclusion: countable
status: lean
lean: TopologyByExample.RothbergerCompact.countable_space
---
## Statement

Every [σ-relatively compact](../properties/sigma-relatively-compact.md)
[Rothberger](../properties/rothberger.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) is
[countable](../properties/countable.md).

## Proof

Write the space as a countable union of sets each covered by finitely
many members of every open cover of the space. Each such set is
[countable](rothberger-gdelta-compact-subsets.md), so their union is
countable. $\blacksquare$
