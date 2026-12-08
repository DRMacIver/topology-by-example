---
name: Crowded locally connected countable dense homogeneous subspaces of the real line are homogeneous
kind: implication
hypotheses:
- locally-connected
- embeddable-in-real-line
- countable-dense-homogeneous
- ~has-isolated-point
conclusion: homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_cdh_noIsolatedPoint_homogeneous
---
## Statement

Every [locally connected](../properties/locally-connected.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space [embeddable in the real line](../properties/embeddable-in-real-line.md) without [isolated points](../properties/has-isolated-point.md) is [homogeneous](../properties/homogeneous.md).

## Proof

Every connected component is an open interval without endpoints (as endpoints are incompatible with countable dense homogeneity) and is therefore homeomorphic to $\mathbb{R}$, making the space a discrete sum of copies of $\mathbb{R}$. $\blacksquare$
