---
name: Paths in spaces without Cantor copies
kind: implication
hypotheses: [t2, ~contains-cantor-set]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ContainsCantorSet.totallyPathDisconnected
---
## Statement

Every [Hausdorff](../properties/t2.md) space containing no [Cantor set](../properties/contains-cantor-set.md) is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Every path has [countable image](no-cantor-countable-images.md).
This compact connected Hausdorff image has
[at most one point](compact-sets-countable-t2-punctiform.md). $\blacksquare$
