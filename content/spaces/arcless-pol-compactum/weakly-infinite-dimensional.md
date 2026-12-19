---
value: true
status: lean
lean: TopologyByExample.ArclessPol.weaklyInfiniteDimensional
---
The space $G$ is countable-dimensional. Indeed, at the initial stage choose a countable dense set missing the marked point. At each subsequent stage lift the preceding set and add a countable dense set of irrational heights in every inserted interval. The chosen points avoid all marks and lift uniquely. A connected set avoiding their lifts in the limit projects to a point at every stage, by induction on the stages. This gives a countable dispersion set and hence a [decomposition into two zero-dimensional subspaces](../../theorems/dispersion-sigma-compact-subspace-dimension.md).

Group points above $Y\setminus M$ by a piece of the cover containing their projection and by the finite set of cuts through it. Each group embeds in the product of the piece and finitely many copies of $G$, by retaining only the corresponding coordinates. Indeed each point of the group is the unique preimage of its image under this projection of the compact resolution, which gives continuity of the inverse on the group. The pieces embed in finite-dimensional Euclidean spaces. Thus these countably many groups are countable-dimensional, and so is their union.

Given a sequence of disjoint closed pairs, reserve the first pair. For the rest [choose partitions](../../theorems/countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional.md) avoiding successively the zero-dimensional sets in a countable cover of that union. Their intersection is compact and lies over $M$, where the projection is a homeomorphism. It is therefore totally disconnected and hence zero-dimensional. The reserved pair admits a partition missing this intersection. $\blacksquare$
