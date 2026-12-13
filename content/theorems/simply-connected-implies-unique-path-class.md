---
name: Simply connected spaces have a unique path class for each pair of points
kind: implication
hypotheses: [simply-connected]
conclusion: unique-path-class
status: lean
lean: TopologyByExample.uniquePathClass_of_simplyConnectedSpace
---
## Statement

Every [simply connected](../properties/simply-connected.md) space has a
[unique path class](../properties/unique-path-class.md) for each pair of points.

## Proof

Path connectedness gives a path between the two points, and simple
connectedness makes any two such paths homotopic with the endpoints fixed.
$\blacksquare$
