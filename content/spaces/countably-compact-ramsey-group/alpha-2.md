---
value: false
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.not_alpha_two
lean_proof: TopologyByExample.Alpha.CompactRamsey.System.not_alpha_two (TopologyByExample.Alpha.CompactRamsey.system required_pos_ch)
---
Each row $g(R_i)$ of the [unchanged graph](index.md) is countably
infinite and converges to zero. This holds in the first coordinates
because the unit vectors have distinct positions, and in each second
coordinate because the [construction](results/construction.md)
requires every character to vanish cofinitely on $R_i$.

Suppose a set converging to zero met every such row. Pick a point
of it in each row. The chosen points are distinct, so their sequence
converges to zero. Its first-coordinate range would then be
[controlled](results/control.md) by a good family and would
[miss a row](results/masks.md), a contradiction. In particular no
convergent amalgamation at zero meets every row in an infinite set.
$\blacksquare$
