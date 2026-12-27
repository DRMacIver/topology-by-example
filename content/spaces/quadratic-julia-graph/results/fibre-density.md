---
name: 'A path component dense in each connected Julia fibre'
status: lean
lean: TopologyByExample.juliaSet_subset_closure_pathComponent_of_mem
order: 12
---
## Statement

Let $P$ be the path component of $(-2,0)$ in $\mathcal J$.
For every $c\in M$ the set $\{z:(c,z)\in P\}$ is dense in $J_c$.

## Proof

The Mandelbrot set is [arc connected](../../mandelbrot-set/arc-connected.md).
By [lifting paths](backward-paths.md) the section of $P$ at $c$ contains
the backward orbit of a fixed point in $J_c$. This orbit is
[dense](../../../families/quadratic-julia-sets/results/backward-orbits.md)
in $J_c$. $\blacksquare$
