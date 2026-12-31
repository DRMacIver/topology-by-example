---
value: false
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.not_alpha_half
lean_proof: TopologyByExample.Alpha.CompactRamsey.System.not_alpha_half (TopologyByExample.Alpha.CompactRamsey.diagonalSystem required_pos_ch)
---
The rows $g(R_i)$ are pairwise disjoint and countably infinite.
Each tends to zero since the units do and each character vanishes
cofinitely on every $R_i$ by the
[construction](results/construction.md).

Suppose a countably infinite set tending to zero contains almost
all points of infinitely many of these rows. Enumerate it without
repetition as $(x_j,y_j)$ and choose a
[stage recording this sequence](results/projection.md) repeated
in every row. At this stage $\alpha$ we have
$\chi_\alpha(x_j)=y_j(\alpha)$ for all $j$. This is eventually zero,
so requirement 3 forces $\{x_j:j\in\mathbb N\}$ to be controlled
by the family at the end of the stage. It therefore
[misses infinitely many units](results/masks.md) of all but
finitely many rows. This contradicts the supposed coverage.
$\blacksquare$
