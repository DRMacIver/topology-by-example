---
name: 'The input embeds as a closed subspace'
order: 1
status: lean
lean: TopologyByExample.Alpha.Torus.Branch.closed
---
## Statement

In the [extension](../index.md), $X$ embeds as a closed subspace
of $Y$.

## Proof

Take the fibre with second component zero. By the
[null coefficient test](../../../theorems/circle-matrix-null-coefficients.md)
applied to constant sequences, this fibre is precisely
$S\times\{0\}$. The second projection is continuous and zero is a
closed point, so the fibre is closed. $\blacksquare$
