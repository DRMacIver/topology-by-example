---
name: 'Continuity inherited from the Julia set'
status: lean
lean: TopologyByExample.continuousAt_quadraticFilledJuliaCompact_of_continuousAt
order: 22
---
## Statement

If $b\mapsto J_b$ is continuous at $c$ in the Hausdorff metric,
then so is $b\mapsto K_b$.

## Proof

By the [continuity criterion for $J$](../../quadratic-julia-sets/results/continuity.md)
there are two cases. Off the Mandelbrot boundary the same
[stable interior criterion](../../../theorems/compact-sets-stable-interior.md)
used there gives continuity of $K$. In the other case $K_c=J_c$.
Now every open set meeting $K_c$ meets all nearby $J_b$ and hence
all nearby $K_b$. This gives lower semicontinuity at $c$. Together
with [upper semicontinuity](upper-semicontinuity.md) it gives continuity. $\blacksquare$
