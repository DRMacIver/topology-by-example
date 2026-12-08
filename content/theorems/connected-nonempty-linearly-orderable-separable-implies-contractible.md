---
name: Every nonempty connected separable linearly orderable space is contractible
kind: implication
hypotheses: [connected, linearly-orderable, separable]
conditions: [nonempty]
conclusion: contractible
status: lean
lean: TopologyByExample.PolishSpaces.connected_nonempty_linearlyOrderable_separable_contractible
---
## Statement

Every nonempty [connected](../properties/connected.md) [separable](../properties/separable.md)
[linearly orderable](../properties/linearly-orderable.md) space is
[contractible](../properties/contractible.md).

## Proof

By the order-embedding construction for connected separable linearly ordered spaces, $X$ is
homeomorphic to a nonempty order-convex (hence convex) subset of $\mathbb{R}$. Every nonempty
convex subset of $\mathbb{R}$ is contractible by straight-line homotopy. $\blacksquare$
