---
name: 'A Jordan Julia set without bounded turning'
status: lean
lean: TopologyByExample.not_isBoundedTurning_juliaSet_quarter
order: 49
---
## Statement

At $c=1/4$ the [Jordan curve](jordan-locus.md) $J_c$ fails
[bounded turning](../../../theorems/bounded-turning-local.md).

## Proof

If $J_c$ had bounded turning then so would the closed set $K_c$ by the
[boundary criterion](../../../theorems/bounded-turning-frontier.md).
This contradicts the [cusp obstruction for the filled Julia set](../../filled-quadratic-julia-sets/results/cusp.md). $\blacksquare$
