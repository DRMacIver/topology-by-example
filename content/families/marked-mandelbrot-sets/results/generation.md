---
name: 'Finite generation singles out the critical mark'
status: lean
lean: TopologyByExample.fgHomology_markedMandelbrotSet_iff
order: 27
---
## Statement

The integral homology of $M_z$ is finitely generated and vanishes
in all sufficiently high degrees if and only if $z=0$.

## Proof

All the [positive homology groups](homology.md) vanish.
For $z\ne0$ the [rank in degree zero](rank.md) is continuum.
At $z=0$ the [Mandelbrot set is contractible](../../../spaces/mandelbrot-set/contractible.md),
so the degree-zero group is infinite cyclic. $\blacksquare$
