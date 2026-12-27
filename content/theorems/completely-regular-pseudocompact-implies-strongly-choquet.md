---
name: 'Completely regular pseudocompact spaces are strongly Choquet'
kind: implication
hypotheses: [completely-regular, pseudocompact]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.OpenClusters.strongly_choquet
---
## Statement

Every completely regular pseudocompact space is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

At each turn the second player chooses an open neighbourhood of the
marked point whose closure lies inside the first player's open set.
Regularity permits this. In any play the replies form a decreasing
sequence of nonempty open sets. A [common point of their closures](pseudocompact-open-intersection.md)
lies in every open set played by the first player. $\blacksquare$
