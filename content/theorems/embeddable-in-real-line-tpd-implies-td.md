---
name: Totally path-disconnected subspaces of the real line are totally disconnected
kind: implication
hypotheses:
- embeddable-in-real-line
- totally-path-disconnected
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_totallyPathDisconnected_totallyDisconnected
---
## Statement

Every [totally path-disconnected](../properties/totally-path-disconnected.md) space [embeddable in the real line](../properties/embeddable-in-real-line.md) is [totally disconnected](../properties/totally-disconnected.md).

## Proof

Any nondegenerate connected subspace of $\mathbb{R}$ is an interval of positive length and therefore contains a nonconstant path. $\blacksquare$
