---
name: Hausdorff biconnected spaces are totally path disconnected
kind: implication
hypotheses: [biconnected, t2]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace
---
## Statement

A [Hausdorff](../properties/t2.md) [biconnected](../properties/biconnected.md)
space is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The interval $[0,1]$ is connected and locally connected. Therefore
[every continuous map](continuous-maps-into-hausdorff-biconnected-spaces.md)
from the interval to the space takes the same value at both endpoints.
$\blacksquare$
