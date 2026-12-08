---
name: Connected subspaces of the real line are locally compact
kind: implication
hypotheses:
- connected
- embeddable-in-real-line
conclusion: locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyCompact
---
## Statement

Every [connected](../properties/connected.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) is [locally compact](../properties/locally-compact.md).

## Proof

The image of an embedding into $\mathbb{R}$ is an interval, so every point lies in a compact closed subinterval that is a neighbourhood in the subspace topology. $\blacksquare$
