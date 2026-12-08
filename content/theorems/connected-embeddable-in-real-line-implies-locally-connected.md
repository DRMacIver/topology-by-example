---
name: Connected subspaces of the real line are locally connected
kind: implication
hypotheses:
- connected
- embeddable-in-real-line
conclusion: locally-connected
status: lean
lean: TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyConnected
---
## Statement

Every [connected](../properties/connected.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) is [locally connected](../properties/locally-connected.md).

## Proof

The image of an embedding into $\mathbb{R}$ is an interval, whose open subintervals form a basis of connected open neighbourhoods. $\blacksquare$
