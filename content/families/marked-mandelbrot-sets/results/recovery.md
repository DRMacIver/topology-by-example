---
name: 'Continuous recovery of the squared mark'
status: lean
lean: TopologyByExample.exists_continuous_quadratic_mark_sq
order: 21
---
## Statement

On the family of nonempty compact plane sets $B$ with
$\partial M_z\subseteq B\subseteq M_z$ for some $z$, the map
$B\mapsto z^2$ is well defined and continuous in the Hausdorff metric.

## Proof

The boundaries are [lower semicontinuous](../../marked-mandelbrot-boundaries/results/moving.md).
The graph of $M_z$ is the [filled Julia graph](../../../spaces/filled-quadratic-julia-graph/index.md)
with coordinates reversed. It is closed, and
[proper projection to the parameter plane](../../../spaces/filled-quadratic-julia-graph/results/parameter.md)
makes the marks whose sets meet a fixed compact set a compact set.
Thus the [closed family criterion](../../../theorems/compact-fibre-inclusions.md)
applies, including after restriction to any closed set of marks.

By [comparison](comparison.md), $\partial M_z\subseteq M_w$ forces
$z^2=w^2$. The [recovery theorem](../../../theorems/compact-fibre-recovery.md)
now applies with $\phi(z)=z^2$, since the Vietoris topology here is
induced by Hausdorff distance. $\blacksquare$
