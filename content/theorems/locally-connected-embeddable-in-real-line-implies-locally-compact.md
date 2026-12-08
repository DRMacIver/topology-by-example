---
name: Locally connected subspaces of the real line are locally compact
kind: implication
hypotheses:
- locally-connected
- embeddable-in-real-line
conclusion: locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact
---
## Statement

Every [locally connected](../properties/locally-connected.md) space [embeddable in the real line](../properties/embeddable-in-real-line.md) is [locally compact](../properties/locally-compact.md).

## Proof

Each connected component of a locally connected subspace of $\mathbb{R}$ is open in the subspace and is an interval in $\mathbb{R}$, hence locally compact. $\blacksquare$
