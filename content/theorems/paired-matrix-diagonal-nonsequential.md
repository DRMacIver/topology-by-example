---
name: 'Nonsequentiality of the paired cells alone'
kind: general
concerns:
  properties: [countable, sequential, almost-discrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Crossed.paired_not_sequential
---
## Statement

In the product of the two sides of a
[matrix space with incompatible diagonals](../families/paired-alpha-matrices/index.md),
the subspace $Z$ of all pairs of corresponding cells, including the
pair $o$ of corners, is not [sequential](../properties/sequential.md).

## Proof

Take the row-finite set $E$ from the fourth condition on the tests.
The corresponding set of pairs $B\subseteq Z$ misses $o$, but every
product neighbourhood of $o$ meets $B$ by that condition.
Thus $o\in\overline B$ in $Z$.

Every point of $Z$ other than $o$ is isolated, so a sequence in
$B$ can only converge outside $B$ at $o$. Both its projections
would then converge to the respective corners. The set of cell
indices used would be admissible on both sides, and it is row-finite
as a subset of $E$. Thus it is finite by the third condition. A finite
set is closed here, so convergence to $o$ is impossible.
Consequently $B$ is sequentially closed and fails to be closed.
$\blacksquare$
