---
name: Homogeneous non-totally-disconnected subspaces of the real line are locally connected
kind: implication
hypotheses:
- embeddable-in-real-line
- homogeneous
- ~totally-disconnected
conclusion: locally-connected
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_locallyConnected
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) and not [totally disconnected](../properties/totally-disconnected.md) is [locally connected](../properties/locally-connected.md).

## Proof

A nondegenerate connected component in $\mathbb{R}$ is a nondegenerate interval; homogeneity forces every point to lie in an open interval contained in the image, so the space is homeomorphic to a discrete union of open intervals and is therefore locally connected. $\blacksquare$
