---
name: 'Degree-zero homology at noncritical marks'
status: lean
lean: TopologyByExample.rank_H0_frontier_markedMandelbrotSet
order: 16
when: [noncritical]
---
## Statement

For every $z\ne0$ and every nonzero commutative ring $R$, the module
$H_0(\partial M_z;R)$ has rank continuum.

## Proof

The [component correspondence](components.md) identifies the
component space with that of $M_z$. It therefore contains an
[open copy of Cantor space](../../marked-mandelbrot-sets/results/components.md).
The [rank formula](../../../theorems/component-homology-rank.md)
applies to this second countable Hausdorff boundary. $\blacksquare$
