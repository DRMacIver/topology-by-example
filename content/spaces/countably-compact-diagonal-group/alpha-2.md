---
value: true
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.alpha_two
lean_proof: TopologyByExample.Alpha.CompactRamsey.System.alpha_two (TopologyByExample.Alpha.CompactRamsey.diagonalSystem required_pos_ch)
---
Given an array whose rows converge to a common point, translate
the limit to zero. Choose a [stage recording the array](results/projection.md).
Its visible rows converge to zero. Requirement 1 of the
[construction](results/construction.md) gives a strictly increasing
$b:\mathbb N\to\mathbb N$ and cofinite convergence to zero on the
selected pairs. In particular $(n,b(n+1))$ is selected for every
$n$, since $n\le b(n)$. These pairs are distinct, so the diagonal
converges visibly to zero. Its first coordinates are prescribed at
the stage, giving [convergence in the group](results/extension.md).
Translate back and apply the
[sequence diagonal criterion](../../theorems/alpha-2-of-sequence-diagonal.md).
$\blacksquare$
