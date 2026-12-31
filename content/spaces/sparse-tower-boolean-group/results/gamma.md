---
name: The γ property of the sparse tower in Cantor space
order: 1
status: lean
lean: TopologyByExample.Alpha.TowerGroup.gamma
---
## Statement

The subspace $B$ of Cantor space satisfies
[$S_1(\Omega,\Gamma)$](../../../theorems/gamma-cover-diagonal-selection.md).

## Proof

The [Michael modification](../../michael-sparse-tower/gamma-space.md)
is a γ-space. The identity map from that modification onto $B$ is
continuous, since passing to the modification only adds open sets.
Pull back an open $\omega$-cover of $B$ along this map.
A $\gamma$-subcover of the pullback gives a $\gamma$-subcover
of the original cover, by surjectivity. Now apply the
[diagonal selection equivalence](../../../theorems/gamma-cover-diagonal-selection.md).
$\blacksquare$
