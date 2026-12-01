---
name: Locally connected Hausdorff biconnected spaces have at most one point
kind: implication
hypotheses: [biconnected, t2, locally-connected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.BiconnectedSpace.subsingleton_of_locallyConnectedSpace
---
## Statement

A [locally connected](../properties/locally-connected.md)
[Hausdorff](../properties/t2.md) [biconnected](../properties/biconnected.md)
space has [at most one point](../properties/subsingleton.md).

## Proof

The space is connected by biconnectedness. Apply the
[theorem on continuous maps into Hausdorff biconnected spaces](continuous-maps-into-hausdorff-biconnected-spaces.md)
to its identity map. Any two points have the same image, so they coincide.
$\blacksquare$
