---
name: "Local countable networks give Lindelöf neighbourhoods"
kind: implication
hypotheses: [locally-countable-network]
conclusion: locally-lindelof
status: lean
lean: TopologyByExample.LocallyCountableNetwork.lindelof
---
## Statement

If $X$ [locally has a countable network](../properties/locally-countable-network.md), then $X$ is [locally Lindelöf](../properties/locally-lindelof.md).

## Proof

Fix one of the chosen neighbourhoods. Given an open cover of it,
choose for each network member lying in some member of the cover one
such cover member. These countably many choices still cover the neighbourhood. $\blacksquare$
