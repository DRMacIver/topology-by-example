---
name: Two odd generators and the projective generators
status: lean
lean: TopologyByExample.BlowUp.Examples.Handled.rational
order: 2
---
## Statement

The positive rational homology groups of $T$ are one-dimensional
in degrees $2,4,\ldots,d$ and $3,d-3$ and vanish otherwise.

## Proof

Take the [ordinary blow-up around $P$](../../order-complex-blow-ups/index.md)
at parameter $r+1$. Its [positive rational homology](../../order-complex-blow-ups/results/homology.md)
has one generator in each even degree through $d$.
The [change in homology](../../../theorems/blow-up-sphere-product-homology.md)
adds the generators of the two spheres. The odd degrees $3,d-3$
are distinct since $d\ge8$. $\blacksquare$
