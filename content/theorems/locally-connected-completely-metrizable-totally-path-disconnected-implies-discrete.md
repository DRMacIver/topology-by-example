---
name: Locally connected completely metrizable totally path disconnected spaces are
  discrete
kind: implication
hypotheses:
- completely-metrizable
- locally-connected
- totally-path-disconnected
conclusion: discrete
status: lean
lean: TopologyByExample.PolishSpaces.locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md), [locally connected](../properties/locally-connected.md), [totally path disconnected](../properties/totally-path-disconnected.md) space is [discrete](../properties/discrete.md).

## Proof

Every completely metrizable locally connected space is locally path connected. Each point therefore has a path-connected open neighbourhood $U$. Because the space is totally path disconnected, $U$ can contain only that point, so every singleton is open. $\blacksquare$
