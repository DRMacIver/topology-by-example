---
name: 'Nowhere locally compact even over the boundary'
status: lean
lean: TopologyByExample.not_exists_compact_mem_nhds_boundaryJuliaGraph
order: 6
---
## Statement

No point of $\mathcal J_B$ has a compact neighbourhood in
$\mathcal J_B$.

## Proof

*The critical line.* Write $S=\mathcal J_B$. For every $c\in B$,
$(c,0)\in\overline S$. Indeed the [parameters where zero eventually
reaches a fixed point](../../mandelbrot-boundary/results/fixed-landing.md)
with $c\ne0$ are dense in $B$. There the eventual fixed point is
repelling, so complete invariance puts $0$ in the Julia set.
For parabolic $c$ it belongs to [the interior of $K_c$](../../../families/filled-quadratic-julia-sets/results/parabolic-basin.md),
so $(c,0)\in\overline S\setminus S$.

*Propagation.* The map $T(c,z)=(c,z^2+c)$ is continuous and open,
being a square map in the second coordinate followed by a shear.
Complete invariance $T^{-1}(S)=S$ passes to the closure because
inverse image under a continuous open map commutes with closure.
It also passes to $\overline S\setminus S$. Hence over each parabolic
parameter the missing set contains every iterated preimage of $0$.
These preimages accumulate on the whole Julia set, as in the
[argument for the added points](../../boundary-filled-quadratic-julia-graph/results/added.md).

*All parameters in $B$.* The [open projection](../../quadratic-julia-graph/results/projection.md)
and [density of parabolic parameters](../../mandelbrot-boundary/results/parabolic.md)
show that every open set meeting $S$ meets one of these parabolic
fibres of $S$. Thus $S\subseteq\overline{\overline S\setminus S}$.
Apply the [compact neighbourhood criterion](../../../theorems/compact-neighbourhood-criterion.md). $\blacksquare$
