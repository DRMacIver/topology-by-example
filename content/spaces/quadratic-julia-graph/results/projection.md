---
name: 'Open projection to the parameter plane'
status: lean
lean: TopologyByExample.isOpenMap_fst_quadraticJuliaGraph
order: 1
---
## Statement

The first projection $\pi:\mathcal J\to\mathbb C$ is open.

## Proof

For an open rectangle $U\times V$, the image of its intersection
with $\mathcal J$ is $U\cap\{c:J_c\cap V\ne\varnothing\}$. This is
open by [lower semicontinuity](../../../families/quadratic-julia-sets/results/lower-semicontinuity.md).
Take unions of rectangles. $\blacksquare$
