---
name: 'Infinitely many bounded Fatou components near each Julia point'
status: lean
lean: TopologyByExample.infinite_fatou_components_near
order: 15
when: [many-components]
---
## Statement

Suppose $\operatorname{int}K_c$ is disconnected. Every plane
neighbourhood of every point of $J_c$ meets infinitely many distinct components of
$\operatorname{int}K_c$.

## Proof

There are [infinitely many such components](components.md) and the
interior is completely invariant. We have $c\ne0$, since
[$K_0$ is a closed disc](zero.md). Thus the closure of the full backward orbit
of each $y\in K_c$ contains $J_c$, by the omitted values argument
in the [local connectedness criterion](../../quadratic-julia-sets/results/patches.md).
The polynomial $f_c$ is open and continuous. Apply the
[backward orbit theorem for components](../../../theorems/backward-orbits-many-components.md)
inside the compact set $K_c$. $\blacksquare$
