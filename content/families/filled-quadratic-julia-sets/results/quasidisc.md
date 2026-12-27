---
name: 'The closed quasidisc locus'
status: lean
lean: TopologyByExample.isClosedQuasidisc_filledJuliaSet_iff
order: 24
---
## Statement

$K_c$ is the image of the closed unit disc by a quasiconformal
plane homeomorphism exactly when $c$ is in the
[open main cardioid](../../../spaces/mandelbrot-interior/results/cardioid.md).

## Proof

*On the open cardioid.* The [quasicircle theorem](../../quadratic-julia-sets/results/quasicircle.md)
gives a quasiconformal plane homeomorphism taking the unit circle onto $J_c$.
The compact sets bounded by the two curves have
[connected complements](../../quadratic-julia-sets/results/connectedness.md).
Thus the [frontier criterion](../../../theorems/compacta-homeomorphism-frontier.md)
takes the closed disc onto $K_c$.

*If $K_c$ is a closed quasidisc.* Taking frontiers gives a quasicircle
$J_c$. The same [quasicircle theorem](../../quadratic-julia-sets/results/quasicircle.md)
places $c$ in the open cardioid. $\blacksquare$
