---
name: Compact countable dense homogeneous subspaces of the real line are totally disconnected
kind: implication
hypotheses:
- compact
- embeddable-in-real-line
- countable-dense-homogeneous
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_totallyDisconnected
---
## Statement

Every [compact](../properties/compact.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space [embeddable in the real line](../properties/embeddable-in-real-line.md) is [totally disconnected](../properties/totally-disconnected.md).

## Proof

A nondegenerate connected component of a compact subspace of $\mathbb{R}$ is a closed bounded interval whose endpoints are topologically distinguished from interior points, contradicting countable dense homogeneity. $\blacksquare$
