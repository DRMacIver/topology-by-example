---
name: 'Deleting a periodic Julia point'
status: lean
lean: TopologyByExample.finite_components_delete_periodic_juliaSet
order: 13
when: [locally-connected]
---
## Statement

Suppose $J_c$ is locally connected and $z\in J_c$ is periodic. Then
$K_c\setminus\{z\}$ has only finitely many components.

## Proof

There are [finitely many external rays](../../quadratic-julia-sets/results/periodic-rays.md)
at $z$. The remaining directions form finitely many open arcs, each mapping
into one component by the landing map. Every component meets
$J_c\setminus\{z\}$, since from any interior point a straight ray avoiding
$z$ reaches the boundary at its first exit. The landing map is onto $J_c$,
so all components occur. $\blacksquare$
