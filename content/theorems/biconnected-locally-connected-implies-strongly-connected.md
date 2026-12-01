---
name: Locally connected biconnected spaces are strongly connected
kind: implication
hypotheses: [biconnected, locally-connected]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace
---
## Statement

Every [locally connected](../properties/locally-connected.md)
[biconnected](../properties/biconnected.md) space is
[strongly connected](../properties/strongly-connected.md).

## Proof

Apply the theorem on [real functions on images of locally connected spaces](biconnected-continuous-images-real-functions.md)
to the identity map of the space. Biconnectedness includes connectedness, so every
continuous real-valued function is constant. $\blacksquare$
