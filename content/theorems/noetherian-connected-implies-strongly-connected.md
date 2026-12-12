---
name: Connected Noetherian spaces are strongly connected
kind: implication
hypotheses: [noetherian, connected]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.NoetherianValues.stronglyConnected
---
## Statement

Every [connected](../properties/connected.md) [Noetherian](../properties/noetherian.md) space is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $f:X\to\mathbb R$ be continuous. Every subset of $f(X)$ is the image of its preimage, which is compact. Thus every subset of $f(X)$ is compact and hence closed in $f(X)$. The image is therefore discrete. Since it is connected, it contains at most one point. $\blacksquare$
