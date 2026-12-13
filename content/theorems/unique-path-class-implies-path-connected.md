---
name: A space with a unique path class for each pair of points is path connected
kind: implication
hypotheses: [unique-path-class]
conclusion: path-connected
status: lean
lean: TopologyByExample.pathPreconnectedSpace_of_uniquePathClass
cross_ids:
  pi-base: [T000590]
---
## Statement

A space with a [unique path class](../properties/unique-path-class.md)
for each pair of points is [path connected](../properties/path-connected.md).

## Proof

For any two points, a representative of their path class joins them.
$\blacksquare$
