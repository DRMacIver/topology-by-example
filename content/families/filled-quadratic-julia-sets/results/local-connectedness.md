---
name: 'Passing local connectedness across the boundary'
status: lean
lean: TopologyByExample.locallyConnectedSpace_filledJuliaSet_iff_juliaSet
order: 8
---
## Statement

$K_c$ is locally connected if and only if $J_c$ is locally connected.

## Proof

For $c\notin M$ the two sets [coincide](../../quadratic-julia-sets/results/cantor.md).
For $c\in M$ the filled set is a [continuum](connectedness.md) with
[connected exterior](../../quadratic-julia-sets/results/connectedness.md).
If $K_c$ is locally connected, Torhorst's theorem applied to this exterior
gives local connectedness of its boundary $J_c$.

Conversely, interior points of $K_c$ have disc neighbourhoods. At $p\in J_c$
choose a connected neighbourhood in $J_c$ inside $B(p,\varepsilon)$
containing $J_c\cap B(p,3\delta)$ with $3\delta<\varepsilon$. From each
interior point within $\delta$ of $p$ draw the segment to a nearest boundary
point. Its length is at most $\delta$, and it stays in $K_c$ since an earlier
exit would meet the boundary sooner. Adding all these segments gives a
connected neighbourhood in $K_c$ inside $B(p,\varepsilon)$. $\blacksquare$
