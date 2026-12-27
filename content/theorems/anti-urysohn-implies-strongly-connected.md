---
name: "Real functions on anti-Urysohn spaces"
kind: implication
hypotheses: [anti-urysohn]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.AntiUrysohnSpace.stronglyConnected
---
## Statement

Every [anti-Urysohn](../properties/anti-urysohn.md) space is [strongly connected](../properties/strongly-connected.md).

## Proof

The real line is Urysohn, so every continuous real function is
[constant](anti-urysohn-maps-to-urysohn.md). $\blacksquare$
