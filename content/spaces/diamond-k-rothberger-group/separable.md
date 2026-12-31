---
value: true
status: lean
lean: TopologyByExample.Alpha.DiamondGroup.separable
lean_proof: TopologyByExample.Alpha.DiamondGroup.separable required_pos_diamond
---
Let $H$ be the closure in $G$ of the countable subgroup of finite
sums of the [initial points](index.md) $e_{nk}$. This is a closed
subgroup. Whenever $H$ contains the images of all unit vectors
of a row, it contains the entire row image, by continuity and
density of the finitely supported vectors in $P$.

Thus $H$ contains every initial row. At each subsequent stage the
images of the unit vectors of the newly added row are represented
by codes from earlier rows. These equalities
[persist in the final group](results/construction.md). By induction
$H$ contains all row images and hence $H=G$.
$\blacksquare$
