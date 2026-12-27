---
name: "Clopen sets in a compact space with a countable k-network"
kind: implication
hypotheses: [compact, countable-k-network]
conclusion: countably-many-clopen-sets
status: lean
lean: TopologyByExample.Cardinals.countablyManyClopenSets_of_compact
---
## Statement

Every [compact](../properties/compact.md) space with a
[countable $k$-network](../properties/countable-k-network.md) has
[countably many clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

A clopen set $U$ is compact, being closed in a compact space.
Apply the $k$-network condition to the compact set $U$ in the open set
$U$. It follows that $U$ is a finite union of members of the network.
There are only countably many such unions. $\blacksquare$
