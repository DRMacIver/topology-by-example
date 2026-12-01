---
name: Connected locally arc connected Hausdorff spaces are arc connected
kind: implication
hypotheses: [connected, locally-arc-connected, t2]
conclusion: arc-connected
status: lean
lean: TopologyByExample.arcConnectedSpace_of_preconnected_locallyArcConnected
---
## Statement

Every [connected](../properties/connected.md), [locally arc connected](../properties/locally-arc-connected.md)
[Hausdorff](../properties/t2.md) space is [arc connected](../properties/arc-connected.md).

## Proof

Declare two points equivalent when they coincide or can be joined by an arc.
An arc can be reversed, and [two arcs can be joined](joining-arcs-in-hausdorff-spaces.md),
so this is an equivalence relation. Each point has an arc connected open
neighbourhood contained in its class. Thus every class is open and its
complement, a union of other classes, is open as well. Connectedness puts
any two points in the same class. $\blacksquare$
