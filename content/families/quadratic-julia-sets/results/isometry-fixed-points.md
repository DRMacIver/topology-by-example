---
name: 'Isometries detect whether the critical point is in the Julia set'
status: lean
lean: TopologyByExample.PlanarLipschitz.julia_isometry_iff
order: 61
---
## Statement

Every isometric embedding $J_c\to J_c$ has a fixed point if and
only if $0\in J_c$.

## Proof

The filled Julia set is invariant under the
[half-turn](../../filled-quadratic-julia-sets/results/isometry-fixed-points.md) $z\mapsto-z$,
so its boundary $J_c$ is also invariant. The result follows from
[boundedness](../values/compact.md) and the
[symmetry criterion](../../../theorems/isometry-fixed-symmetric-set.md).
$\blacksquare$

When $0\in J_c$, every isometric embedding $J_c\to J_c$
[fixes the centre](../../../theorems/isometry-centre-symmetric-set.md) $0$.
