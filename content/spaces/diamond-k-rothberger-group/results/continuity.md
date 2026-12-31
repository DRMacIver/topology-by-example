---
name: 'Testing continuity on the finite blocks'
order: 9
status: lean
lean: TopologyByExample.Alpha.CompactDual.on_pieces
---
## Statement

For any space $Y$, a map $f$ from the [group $G$](../index.md)
to $Y$ is continuous if and only if $f|_{K_E}$ is continuous for every
finite set $E$ of row indices.

## Proof

*Continuity on the blocks suffices.* Every compact subset of $G$
[lies in a block](blocks.md). Hence for every open $U\subseteq Y$
the set $f^{-1}(U)$ has open trace on each compact subset.
The group is [strictly Fréchet–Urysohn](../strictly-frechet-urysohn.md),
so every closure point is a sequential limit by constant choices
of the input sets. Thus $G$ is
[sequential](../../../theorems/frechet-urysohn-implies-sequential.md),
hence a [$k_2$-space](../../../theorems/sequential-implies-k2-space.md)
and a [$k_1$-space](../../../theorems/k2-space-implies-k1-space.md).
It follows that $f^{-1}(U)$ is open.

*Continuity on $G$ suffices.* A continuous map restricts continuously
to each subspace. $\blacksquare$
