---
name: Noetherian spaces with a countable $k$-network are second countable
kind: implication
hypotheses: [noetherian, countable-k-network]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountable_of_noetherian_network
cross_ids:
  pi-base: [T000687]
---
## Statement

Every [Noetherian](../properties/noetherian.md) space with a
[countable $k$-network](../properties/countable-k-network.md) is
[second countable](../properties/second-countable.md).

## Proof

Every open set $U$ is compact. Applying the $k$-network property to
the compact set $U$ inside the open set $U$ expresses $U$ as a finite
union of network members. There are only countably many such unions,
so the topology itself is a countable base. $\blacksquare$

More generally, [core-compact spaces with a countable $k$-network are second countable](core-compact-countable-k-network-implies-second-countable.md).
