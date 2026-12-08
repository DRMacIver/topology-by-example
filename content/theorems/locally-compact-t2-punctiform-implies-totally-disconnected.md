---
name: Locally compact Hausdorff punctiform spaces are totally disconnected
kind: implication
hypotheses:
- locally-compact
- t2
- punctiform
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.PolishSpaces.locallyCompact_t2_punctiform_totallyDisconnected
---
## Statement

Every [locally compact](../properties/locally-compact.md), [Hausdorff](../properties/t2.md), [punctiform](../properties/punctiform.md) space is [totally disconnected](../properties/totally-disconnected.md).

## Proof

Every connected component $C$ of a locally compact Hausdorff space is closed, hence locally compact, Hausdorff, connected, and punctiform; since a locally compact nonempty space is not nowhere locally compact, $C$ has at most one point. $\blacksquare$
