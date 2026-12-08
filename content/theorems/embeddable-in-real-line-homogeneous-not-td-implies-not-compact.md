---
name: Homogeneous non-totally-disconnected subspaces of the real line are not compact
kind: implication
hypotheses:
- embeddable-in-real-line
- homogeneous
- ~totally-disconnected
conclusion: ~compact
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_not_compact
---
## Statement

No [homogeneous](../properties/homogeneous.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) and not [totally disconnected](../properties/totally-disconnected.md) is [compact](../properties/compact.md).

## Proof

Every connected component is a nondegenerate open interval in $\mathbb{R}$ and is therefore non-compact, whereas connected components of a compact space are closed and hence compact. $\blacksquare$
