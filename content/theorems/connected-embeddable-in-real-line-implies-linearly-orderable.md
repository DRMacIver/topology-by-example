---
name: Connected subspaces of the real line are linearly orderable
kind: implication
hypotheses:
- connected
- embeddable-in-real-line
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.PolishSpaces.connected_embeddableInRealLine_linearlyOrderable
---
## Statement

Every [connected](../properties/connected.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) is [linearly orderable](../properties/linearly-orderable.md).

## Proof

The image of an embedding into $\mathbb{R}$ is connected, hence an interval (order-convex subset of $\mathbb{R}$), on which the subspace topology coincides with the inherited linear order topology. $\blacksquare$
