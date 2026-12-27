---
name: 'The quasicircle locus'
status: lean
lean: TopologyByExample.isQuasicircle_juliaSet_iff
order: 48
---
## Statement

$J_c$ is a [quasicircle](../../../theorems/quasicircle-bounded-turning.md)
if and only if $c$ lies in the [open main cardioid](../../../spaces/mandelbrot-interior/results/cardioid.md).

## Proof

*On the main cardioid.* This is the interior component of zero.
Use [quasiconformal conjugacy](ambient-conjugacy.md) to
[the unit circle at zero](zero.md).

*Every quasicircle comes from the open cardioid.* A quasicircle is a
Jordan curve. By the [Jordan locus theorem](jordan-locus.md) the only
other possibility is $c=1/4$. But quasicircles have
[bounded turning](../../../theorems/quasicircle-bounded-turning.md),
which [fails at the cusp](cusp.md). $\blacksquare$
