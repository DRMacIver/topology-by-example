---
name: 'Degree-zero homology at a noncritical mark'
status: lean
lean: TopologyByExample.rank_H0_markedMandelbrotSet
order: 26
when: [noncritical]
---
## Statement

For $z\ne0$, the module $H_0(M_z;R)$ has rank continuum for every
nonzero commutative ring $R$.

## Proof

The space of components contains an
[open copy of the Cantor set](components.md). As $M_z$ is second
countable and Hausdorff, the [component calculation](../../../theorems/component-homology-rank.md)
applies. In particular the number of path components is also
continuum. $\blacksquare$
