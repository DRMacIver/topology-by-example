---
name: Strongly connected spaces are basically disconnected
kind: implication
hypotheses: [strongly-connected]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.stronglyConnected_basicallyDisconnected
---
## Statement

Every [strongly connected](../properties/strongly-connected.md) space is
[basically disconnected](../properties/basically-disconnected.md).

## Proof

Every continuous real-valued function is constant, so its cozero set is
empty or the whole space. Both have open closures. $\blacksquare$
