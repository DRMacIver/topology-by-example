---
value: true
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.frechet
lean_proof: TopologyByExample.Alpha.CompactRamsey.System.frechet (TopologyByExample.Alpha.CompactRamsey.diagonalSystem required_pos_ch)
---
The first projection to the metric cube $K$ has Fréchet–Urysohn
fibres. Over $x$ the fibre is the $\Sigma$-product based at
$(\chi_\alpha(x))_\alpha$. For a point $y$ in the closure of a
subset of this fibre, choose a sequence from the subset. After each
choice list all coordinates of disagreement with $y$. At step $n$
require agreement on the first $n$ entries of each earlier list,
taking shorter lists in full. These finitely many requirements can
be met and give convergence to $y$ in every coordinate.

The group is [sequentially compact](sequentially-compact.md) and
regular by its [clopen base](zero-dimensional.md), so the
[sequential fibre criterion](../../theorems/sequentially-compact-sequential-fibres.md)
gives sequentiality. Also [$\alpha_2$](alpha-2.md) implies
[$\alpha_3$](../../theorems/alpha-2-implies-alpha-3.md) and hence
[$\alpha_4$](../../theorems/alpha-3-implies-alpha-4.md). A
[sequential topological group with $\alpha_4$ is Fréchet–Urysohn](../../theorems/alpha-4-sequential-group-implies-frechet-urysohn.md).
$\blacksquare$
