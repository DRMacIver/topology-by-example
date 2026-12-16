---
name: A gap below every limit level
order: 2
status: lean
lean: TopologyByExample.EvaluationLevels.gap
---
## Statement

For a continuous image $A$ of a compact Hausdorff space in the
[space of evaluation levels](../index.md) and every nonzero limit
$\lambda<\omega_1$, some $\beta<\lambda$ satisfies
$A\cap((\beta,\lambda)\times Y)=\varnothing$.

## Proof

The initial segment through $\lambda$ is closed, since all levels
strictly above $\lambda$ form an open set. Its inverse image in the
source is compact Hausdorff. Composing the restricted map with
[the projection](projection.md) $q_\lambda$ gives a compact Hausdorff
image in $Y$, which meets the evaluations
[only finitely](../../../theorems/evaluation-points-compact-images.md).
The $e_n$ are distinct since the coordinates include every sequence
in $V$. Thus the indices $i_\lambda(\alpha)$ of the levels met by $A$
below $\lambda$ are bounded by some $m$. Take $\beta=L_\lambda(m)$. $\blacksquare$
