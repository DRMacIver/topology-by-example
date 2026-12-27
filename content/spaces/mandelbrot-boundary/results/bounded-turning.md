---
name: 'Failure of bounded turning'
status: lean
lean: TopologyByExample.not_isBoundedTurning_frontier_mandelbrotSet
order: 47
---
## Statement

The boundary $B$ fails [bounded turning](../../../theorems/bounded-turning-local.md).

## Proof

The [main cardioid](../../mandelbrot-interior/results/cardioid.md) has
its boundary curve in $B$, by the [cardioid boundary formula](../../mandelbrot-interior/results/cardioid-curve.md).
Apply the [cardioid cusp obstruction](../../mandelbrot-set/results/cardioid-cusp.md) to $B\subseteq M$. $\blacksquare$
