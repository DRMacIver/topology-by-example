---
name: 'Every nonempty open subset is homeomorphic to the whole space'
order: 8
status: lean
lean: TopologyByExample.ShiftOrbit.open_copy
---
## Statement

Every nonempty open subset of $X$ is homeomorphic to $X$.

## Proof

Apply the [matching theorem](../../../theorems/matching-countable-open-subsets.md)
to the given open set and $X$ itself, using the clopen base,
homogeneity, countability, Hausdorffness and absence of isolated
points. $\blacksquare$
