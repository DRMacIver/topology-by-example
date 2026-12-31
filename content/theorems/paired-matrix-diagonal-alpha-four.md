---
name: 'Failure of $\alpha_4$ on the paired cells alone'
kind: general
concerns:
  properties: [countable, alpha-4, almost-discrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Crossed.paired_not_four
---
## Statement

Let $X_0,X_1$ be the two sides of a
[matrix space with incompatible diagonals](../families/paired-alpha-matrices/index.md).
In $X_0\times X_1$ let $Z$ consist of the pairs of cells with the
same index, including the pair $o$ of corners.
Then $Z$ fails [$\alpha_4$](../properties/alpha-4.md).

## Proof

By the first condition on the tests, each row of paired cells
converges to $o$ in the product and hence in $Z$. If $Z$ had
$\alpha_4$, the [diagonal property](alpha-4-subsequence-diagonal.md)
would give cells from strictly increasing rows converging to $o$.
The set of cell indices used is infinite and row-finite. Both
projections converge to their respective corners, so this set is
admissible on both sides. The third condition rules this out.
$\blacksquare$
