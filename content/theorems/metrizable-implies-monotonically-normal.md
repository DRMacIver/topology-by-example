---
name: Metrizable spaces are monotonically normal
kind: implication
hypotheses: [metrizable]
conclusion: monotonically-normal
status: lean
lean: TopologyByExample.monotoneNormal_of_metrizable
---
## Statement

Metrizable spaces are monotonically normal.

## Proof

Fix a compatible metric. Singletons are closed. For each $x\in U$ with $U$ open choose a ball centred at $x$ inside $U$ and assign the ball of half the radius. If two assigned balls meet, the distance between their centres is less than the larger of the two original radii. Thus one centre lies in the other original open set. $\blacksquare$
