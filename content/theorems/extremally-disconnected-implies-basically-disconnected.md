---
name: Extremally disconnected spaces are basically disconnected
kind: implication
hypotheses: [extremally-disconnected]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.extremallyDisconnected_basicallyDisconnected
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
space is [basically disconnected](../properties/basically-disconnected.md).

## Proof

A cozero set is open, being the inverse image of $\mathbb{R} \setminus \{0\}$
under a continuous function. Its closure is therefore open. $\blacksquare$
