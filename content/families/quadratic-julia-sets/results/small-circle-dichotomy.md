---
name: 'Small circles everywhere or nowhere'
status: lean
lean: TopologyByExample.circleAccumulation_juliaSet_dichotomy
order: 27
---
## Statement

Either every point of $J_c$ has an embedded circle in every relative
neighbourhood or every point has a relative neighbourhood containing
no embedded circle.

## Proof

The polynomial $f_c$ is continuous and open with at most two points
in each fibre. Its Julia set is compact and completely invariant, and
every Julia point has [dense backward orbit](backward-orbits.md).
Apply the [small circles theorem for dense backward orbits](../../../theorems/backward-orbits-small-circles.md).
The argument includes the critical point when it belongs to $J_c$. $\blacksquare$
