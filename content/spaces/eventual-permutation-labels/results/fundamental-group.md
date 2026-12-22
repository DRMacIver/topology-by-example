---
name: The fundamental group is the group of countably supported permutations
status: lean
lean: TopologyByExample.EventualPermutationLabels.fundamentalGroup
order: 1
---
## Statement

The fundamental group at each point is isomorphic to $G$.

## Proof

Apply the [endpoint argument](../../partial-permutation-labels/results/fundamental-group.md)
to the [contractible covering space](../aspherical.md). Its fibres are
free transitive $G$-sets, so lifting loops identifies the fundamental
group with $G$ up to inversion. $\blacksquare$
