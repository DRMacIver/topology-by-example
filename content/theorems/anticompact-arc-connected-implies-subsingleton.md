---
name: Every anticompact arc-connected space is a subsingleton
kind: implication
hypotheses: [anticompact, arc-connected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.anticompact_injectivelyPathConnected_subsingleton
---
## Statement

Every [anticompact](../properties/anticompact.md), [arc-connected](../properties/arc-connected.md) space has at most one point.

## Proof

If a space $X$ contains two distinct points $x$ and $y$, arc-connectedness yields an injective continuous map $p : [0, 1] \to X$. Its image is compact because $[0, 1]$ is compact, and infinite because $p$ is injective, contradicting anticompactness. $\blacksquare$
