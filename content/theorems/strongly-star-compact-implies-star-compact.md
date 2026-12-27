---
name: 'Strongly star-compact spaces are star-compact'
kind: implication
hypotheses: [strongly-star-compact]
conclusion: star-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.starCompact
---
## Statement

Every [strongly star-compact](../properties/strongly-star-compact.md) space
is [star-compact](../properties/star-compact.md).

## Proof

Choose a finite set with full star. For each point of the set select
one cover member containing it. Their union contains the finite set,
so its star still covers the space. $\blacksquare$
