---
name: Nonempty connected subspaces of the real line are contractible
kind: implication
hypotheses:
- connected
- embeddable-in-real-line
conditions:
- nonempty
conclusion: contractible
status: lean
lean: TopologyByExample.PolishSpaces.connected_nonempty_embeddableInRealLine_contractible
---
## Statement

Every nonempty [connected](../properties/connected.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) is [contractible](../properties/contractible.md).

## Proof

The image of an embedding into $\mathbb{R}$ is a nonempty connected subset, hence a nonempty interval, which is convex and therefore contractible by straight-line homotopy to any point. $\blacksquare$
