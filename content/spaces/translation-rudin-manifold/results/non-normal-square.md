---
name: The square fails normality
status: lean
lean: TopologyByExample.RudinDiagonal.not_normal_square
order: 3
---
## Statement

The square $M\times M$ is not [normal](../../../properties/normal.md).

## Proof

The space is [Hausdorff](../normal-hausdorff.md) and has a
[$G_\delta$-diagonal](../gdelta-diagonal.md).
Normality of the square would give a
[regular $G_\delta$-diagonal](../../../theorems/normal-square-regular-gdelta-diagonal.md).
The space is normal, and [plane charts](../locally-n-euclidean.md)
give local connectedness and compact neighbourhoods. In these
circumstances a regular $G_\delta$-diagonal
[gives a coarser metric](../../../theorems/closed-sections-normal-compression.md),
contrary to [failure of submetrizability](../submetrizable.md). $\blacksquare$
