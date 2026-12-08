---
name: Homogeneous non-totally-disconnected subspaces of the real line are locally compact
kind: implication
hypotheses:
- embeddable-in-real-line
- homogeneous
- ~totally-disconnected
conclusion: locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_locallyCompact
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) and not [totally disconnected](../properties/totally-disconnected.md) is [locally compact](../properties/locally-compact.md).

## Proof

As a homogeneous subspace of $\mathbb{R}$ containing a nondegenerate interval, every point has an open interval neighbourhood in the space, hence a compact closed subinterval neighbourhood. $\blacksquare$
