---
name: Connected spaces with at most three points are biconnected
kind: implication
hypotheses: [connected, ~at-least-four-points]
conclusion: biconnected
status: lean
lean: TopologyByExample.SmallHomotopy.biconnected
---
## Statement

Every [connected](../properties/connected.md) space with fewer than
[four points](../properties/at-least-four-points.md) is
[biconnected](../properties/biconnected.md).

## Proof

A partition into two connected sets each containing at least two
points would require at least four points. $\blacksquare$
