---
name: Extremally disconnected spaces with countably many clopen sets have countably many regular open sets
kind: implication
hypotheses: [extremally-disconnected, countably-many-clopen-sets]
conclusion: countably-many-regular-open-sets
status: lean
lean: TopologyByExample.countable_regularOpen_of_extremallyDisconnected
lean_proof: '@TopologyByExample.countable_regularOpen_of_extremallyDisconnected X t h1 h2'
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
space with [countably many clopen sets](../properties/countably-many-clopen-sets.md)
has [countably many regular open sets](../properties/countably-many-regular-open-sets.md).

## Proof

Let $U$ be regular open. Its closure is open by extremal
disconnectedness, so
$$
U=\operatorname{int}\overline U=\overline U.
$$
Hence $U$ is clopen. Conversely every clopen set is regular open.
The two families therefore coincide. $\blacksquare$
