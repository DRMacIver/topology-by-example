---
name: 'Submaximal $T_1$ spaces have only constant paths'
kind: implication
hypotheses: [t1, submaximal]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.SubmaximalSpace.totallyPathDisconnected
---
## Statement

A [submaximal](../properties/submaximal.md)
[$T_1$](../properties/t1.md) space is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The image of a path is compact and connected. If it contains an isolated
point of the space, that point is clopen in the image so the image is a
singleton. Otherwise the image is [finite](submaximal-compact-nonisolated.md).
A finite $T_1$ space is discrete, and connectedness again gives a singleton. $\blacksquare$
