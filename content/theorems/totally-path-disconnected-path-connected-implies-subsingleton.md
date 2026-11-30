---
name: 'A totally path disconnected, path connected space has at most one point'
kind: implication
hypotheses: [totally-path-disconnected, path-connected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.subsingleton
---
## Statement

A [totally path disconnected](../properties/totally-path-disconnected.md),
[path connected](../properties/path-connected.md) space
[has at most one point](../properties/subsingleton.md).

## Proof

Any two points of a path connected space are joined by a path, and in a totally
path disconnected space two points joined by a path are equal. $\blacksquare$
