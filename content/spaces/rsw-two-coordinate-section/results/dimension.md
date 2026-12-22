---
name: Covering dimension exactly two
status: lean
order: 1
lean: TopologyByExample.MarkedSheets.cut_two_dimension
---
## Statement

The two-coordinate section $R_2$ has covering dimension two.

## Proof

The [opposite face argument](../dim-at-most-one.md) gives the
lower bound. Project $(x,c,0)$ to $((x_0,x_1),c)$. This embeds
$R_2$ into $[0,1]^2$ times the space of codes, since the missing
coordinates are recovered by padding with zeros. The code space
is zero-dimensional by its clopen cylinder base. Apply the
[cube product bound](../../../theorems/covering-dimension-cube-product.md)
to the [separable](../separable.md) metrizable subspace. $\blacksquare$
