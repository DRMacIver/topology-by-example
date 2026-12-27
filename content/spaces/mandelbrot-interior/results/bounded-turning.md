---
name: 'The open cardioid fails bounded turning'
status: lean
lean: TopologyByExample.not_isBoundedTurning_mainCardioid
order: 16
---
## Statement

In its Euclidean metric the component of $0$ in $U$ fails
[bounded turning](../../../theorems/bounded-turning-local.md).

## Proof

If the [open main cardioid](cardioid.md) had bounded turning so would
[its closure](../../../theorems/bounded-turning-closure.md). This
closure lies in $M$ and contains the cardioid curve by continuity of
the parametrisation. Apply the [cusp obstruction](../../mandelbrot-set/results/cardioid-cusp.md). $\blacksquare$
