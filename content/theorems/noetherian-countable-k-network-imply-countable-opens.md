---
name: "A countable k-network in a Noetherian space"
kind: implication
hypotheses: [noetherian, countable-k-network]
conclusion: countably-many-open-sets
status: lean
lean: TopologyByExample.Cardinals.countablyManyOpenSets_of_noetherian
---
## Statement

Every [Noetherian](../properties/noetherian.md) space with a
[countable $k$-network](../properties/countable-k-network.md) has
[countably many open sets](../properties/countably-many-open-sets.md).

## Proof

Each open set $U$ is compact. A finite union of members of the
$k$-network contains $U$ and is contained in $U$, so equals $U$.
The finite unions form a countable family. $\blacksquare$
