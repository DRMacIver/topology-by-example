---
name: 'A locally connected continuum without bounded turning'
status: lean
lean: TopologyByExample.not_isBoundedTurning_mandelbrotSet
order: 12
---
## Statement

In its Euclidean metric $M$ does not have
[bounded turning](../../../theorems/bounded-turning-local.md).

## Proof

Apply the [cardioid cusp obstruction](cardioid-cusp.md) with $S=M$.
The [cardioid curve](../../mandelbrot-interior/results/cardioid-curve.md) lies in $M$. $\blacksquare$
