---
name: Open continuous images of completely Baire spaces
kind: general
concerns: {properties: [completely-baire]}
status: lean
lean: TopologyByExample.CompletelyBaire.image
---
## Statement

Suppose $f:X\to Y$ is a continuous open surjection.
If $X$ is [completely Baire](../properties/completely-baire.md), so is $Y$.

## Proof

Let $F$ be closed in $Y$. Its inverse image is closed and hence
Baire. The restriction to the inverse image is again an open continuous
surjection onto $F$. Given any sequence of dense open sets in $F$,
the preimages are open by continuity and dense by openness. Their
intersection is dense, so its image is dense in $F$ and is contained in the
intersection of the original sets. $\blacksquare$
