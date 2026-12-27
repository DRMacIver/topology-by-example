---
name: 'The topology of a closed ball'
order: 21
status: lean
lean: TopologyByExample.WeakHilbert.ball_homeomorph_hilbertCube
---
## Statement

For $r>0$, the closed norm ball $B_r=\{x\in H:\lVert x\rVert\le r\}$
with its weak topology is homeomorphic to the
[Hilbert cube](../../hilbert-cube/index.md).

## Proof

The coordinate functionals are weakly continuous and separate points.
Consequently the coordinate map embeds the
[weakly compact ball](compact-balls.md) in the Hausdorff space
$\mathbb R^{\mathbb N}$. In particular $B_r$ has a countable base,
by restricting cylinders with rational endpoints. It is convex by
the triangle inequality. Its differences span an infinite-dimensional
space, since $0$ and the vectors with a single nonzero entry $r$ all
belong to $B_r$. Now apply
[Keller’s theorem](../../hilbert-cube/results/compact-convex.md).
$\blacksquare$
