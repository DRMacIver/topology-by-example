---
name: 'The paired rows obstruct $\alpha_4$ in the square'
order: 1
status: lean
lean: TopologyByExample.Alpha.Crossed.not_four_joined_square
---
## Statement

The square of a [matrix space with incompatible diagonals](../index.md)
fails [$\alpha_4$](../../../properties/alpha-4.md).

## Proof

Write $x^i_{nk}$ for cell $(n,k)$ on side $i$. Consider the array
$(x^0_{nk},x^1_{nk})$ in the product of the two sides, a subspace
of the square. For each fixed $n$ the row tends to $(o,o)$ as
$k\to\infty$ since $R_n$ is admissible on both sides.

If the product had $\alpha_4$, we could
[extract a sequence](../../../theorems/alpha-4-subsequence-diagonal.md)
from this array tending to $(o,o)$ with strictly increasing row
indices. The set of its cell indices meets each row at most once.
Its two projections converge to $o$, so the index set is admissible
on both sides. The third condition on the tests makes it finite,
contradicting the strict increase of the row indices.

Hence the product of the sides fails $\alpha_4$. The square fails it by
[heredity](../../../theorems/alpha-properties-hereditary.md).
$\blacksquare$
