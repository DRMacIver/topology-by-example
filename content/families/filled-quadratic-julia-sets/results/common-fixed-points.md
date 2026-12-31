---
name: 'A common fixed point criterion for membership in the Mandelbrot set'
status: lean
lean: TopologyByExample.PlanarLipschitz.filled_common_iff
order: 36
---
## Statement

Fix any nonempty index set $I$. Then $c\in M$ if and only if
every commuting family $(g_i)_{i\in I}$ of nonexpansive self-maps
of $K_c$ has a common fixed point. Here $g$ is *nonexpansive* if
$|g(x)-g(y)|\le|x-y|$ for all $x,y$.

## Proof

When $c\in M$ the [compact](../values/compact.md) filled set is
[connected](connectedness.md) and has
[connected complement](../../quadratic-julia-sets/results/connectedness.md).
Apply the
[common fixed point theorem](../../../theorems/planar-commuting-nonexpansive.md).

Conversely, the family consisting of the same isometric embedding
at every index is commuting and nonexpansive. Thus every isometric
embedding has a fixed point, which [implies $c\in M$](isometry-fixed-points.md).
$\blacksquare$
