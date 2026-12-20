---
name: Locally connected F-spaces are basically disconnected
kind: implication
hypotheses: [f-space, locally-connected]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FSpace.basicallyDisconnected_of_locallyConnected
---
## Statement

Every [locally connected](../properties/locally-connected.md)
[F-space](../properties/f-space.md) is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Every [cozero set is closed](locally-connected-f-space-closed-cozeros.md)
under these hypotheses. Its closure is therefore the cozero set
itself, which is open. $\blacksquare$
