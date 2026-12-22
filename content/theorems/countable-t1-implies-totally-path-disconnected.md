---
name: Countable T₁ spaces are totally path disconnected
kind: implication
hypotheses: [countable, t1]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.of_countable
cross_ids:
  pi-base: [T000238, T000280]
---
## Statement

Every [countable](../properties/countable.md) [T₁](../properties/t1.md) space is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

This is the theorem that
[in a countable T₁ space only equal points are joined by a path](countable-t1-paths-constant.md).
$\blacksquare$
