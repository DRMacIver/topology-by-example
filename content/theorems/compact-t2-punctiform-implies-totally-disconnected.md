---
name: Compact Hausdorff punctiform spaces are totally disconnected
kind: implication
hypotheses:
- compact
- t2
- punctiform
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.PolishSpaces.compact_t2_punctiform_totallyDisconnected
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [punctiform](../properties/punctiform.md) space is [totally disconnected](../properties/totally-disconnected.md).

## Proof

The closure of any connected subset $S$ is compact and connected, hence has at most one point, so $S$ itself has at most one point. $\blacksquare$
