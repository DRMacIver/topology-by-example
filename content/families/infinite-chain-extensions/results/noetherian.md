---
name: Noetherianity
order: 10
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.noetherianSpace_iff
---
## Statement

Suppose compact residuals are closed. Then $E$ is
[Noetherian](../../../properties/noetherian.md) if and only if $Z$ is.

## Proof

*From $Z$ to $E$.* If all subsets of $Z$ are compact, the
[compactness criterion](compact-subsets.md) gives the same for $E$.

*From $E$ to $Z$.* Every subset of $Z$ is the projection of a subset of $E$,
so compactness of all the latter suffices. $\blacksquare$
