---
name: The same sets are compact
order: 2
status: lean
lean: TopologyByExample.Alpha.TransversalStars.Coarse.compact_iff
---
## Statement

A subset of $T$ is compact in the coarser topology if and only if
it is compact in the [original topology](../../star-branch-space/index.md).

## Proof

*Original compactness implies compactness in the coarser topology.*
Every cover by sets open in the coarser topology is a cover by
sets open in the original topology.

*Compactness in the coarser topology implies original compactness.*
Let $K$ be compact in the coarser topology. If it omits the root it
is discrete and therefore finite. Otherwise, for every neighbourhood
$U$ of the root open in the coarser topology, $K\setminus U$ is
compact and discrete, hence finite. Thus $K$ converges to the root
and [still converges in the original topology](convergence.md).
As it contains the root, it is
[compact in that topology](../../star-branch-space/results/compact-sets.md).
$\blacksquare$
