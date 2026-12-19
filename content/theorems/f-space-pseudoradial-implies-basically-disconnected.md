---
name: Pseudoradial F-spaces are basically disconnected
kind: implication
hypotheses: [f-space, pseudoradial]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FSpace.basicallyDisconnected_of_pseudoradial
lean_proof: "@TopologyByExample.FSpace.basicallyDisconnected_of_pseudoradial X t h1 h2"
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md)
[F-space](../properties/f-space.md) is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Every [cozero set is closed](pseudoradial-f-space-closed-cozeros.md)
under these hypotheses. Its closure is therefore the cozero set
itself, which is open. $\blacksquare$
