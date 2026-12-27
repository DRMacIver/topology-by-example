---
name: 'All positive homotopy groups vanish'
status: lean
lean: TopologyByExample.subsingleton_homotopyGroup_markedMandelbrotSet
order: 25
---
## Statement

For every mark $z$, every base point $c\in M_z$ and $n\ge1$,
the group $\pi_n(M_z,c)$ is trivial.

## Proof

Every Jordan curve in $M_z$ bounds a disc in $M_z$ as in the
[homology computation](homology.md). This gives
[based contractions](../../../theorems/jordan-filling-homotopy.md)
even though $M_z$ is [disconnected for $z\ne0$](connectedness.md). $\blacksquare$
