---
name: Counting regular open sets in an extremally disconnected space
kind: implication
hypotheses: [countably-many-clopen-sets, extremally-disconnected]
conclusion: countably-many-regular-open-sets
status: lean
lean: TopologyByExample.countable_regularOpen_of_extremallyDisconnected
lean_proof: '@TopologyByExample.countable_regularOpen_of_extremallyDisconnected X t h2 h1'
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
