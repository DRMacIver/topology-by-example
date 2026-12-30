---
name: 'When every isometry fixes the critical point'
status: lean
lean: TopologyByExample.PlanarLipschitz.julia_isometry_iff
order: 61
---
## Statement

Every isometric embedding $J_c\to J_c$ has a fixed point if and
only if $0\in J_c$. When this holds, all such embeddings fix $0$.

## Proof

The filled Julia set is invariant under the
[half-turn](../../filled-quadratic-julia-sets/results/isometry-fixed-points.md),
so its boundary $J_c$ is also invariant. The result follows from
[boundedness](../values/compact.md) and the
[symmetry criterion](../../../theorems/isometry-fixed-symmetric-set.md).
If the critical point is present, it is the
[common fixed centre](../../../theorems/isometry-centre-symmetric-set.md).
$\blacksquare$
