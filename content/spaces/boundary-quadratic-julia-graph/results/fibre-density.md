---
name: 'A path component dense in every boundary fibre'
status: lean
lean: TopologyByExample.juliaSet_subset_closure_pathComponent_boundary
order: 7
---
## Statement

Let $P_B$ be the path component of $(-2,0)$ in $\mathcal J_B$.
For every $c\in B$ we have
$$
 J_c\subseteq\overline{\{z:(c,z)\in P_B\}}.
$$

## Proof

The boundary is [compact](../../mandelbrot-boundary/compact.md),
[connected](../../mandelbrot-boundary/connected.md) and
[locally connected](../../mandelbrot-boundary/locally-connected.md),
hence path connected by the [Hahn–Mazurkiewicz theorem](../../../theorems/hahn-mazurkiewicz.md). It contains the
left endpoint of the [real trace](../../mandelbrot-set/results/real-trace.md).
Apply [path lifting to the interval](../../quadratic-julia-graph/results/backward-paths.md)
with $A=B$ and $R=\mathcal J_B$. The preimages obtained this way
are [dense](../../../families/quadratic-julia-sets/results/backward-orbits.md)
in $J_c$. $\blacksquare$
