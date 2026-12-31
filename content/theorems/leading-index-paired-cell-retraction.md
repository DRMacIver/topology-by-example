---
name: 'Paired cells as a retract through every point of every dense subspace of a higher power'
kind: general
concerns:
  properties: [countable, t1, almost-discrete, homogeneous, alpha-4, sequential]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.power_retract
---
## Statement

Use a [matrix space with incompatible diagonals](../families/paired-alpha-matrices/index.md)
$X$ with corner $r$ as the label space of a
[leading-index group](../families/leading-index-groups/index.md) $G$.
Let $I$ be countable with at least two elements. For every dense
$D\subseteq G^I$ and $a\in D$, the
[paired-cell subspace](paired-matrix-diagonal-alpha-four.md) $Z$ of
the product of the two sides is a retract of $D$ with the pair of
corners mapped to $a$.

## Proof

Both sides are closed in $X$. In their product the subspace $Z$ is
closed. Indeed, an unmatched pair has at least one isolated coordinate.
Fix that coordinate and exclude its matching cell in the other
coordinate, which is possible by $T_1$ separation. This gives a
neighbourhood missing $Z$. Thus $Z$ is also closed in $X^2$.

Every pair in $Z$ other than $(r,r)$ is isolated in $X^2$. Collapse
$X^2\setminus Z$ to $(r,r)$ and keep $Z$ fixed. For an open set of
$Z$ missing $(r,r)$ the inverse image is a union of open singletons.
For one containing $(r,r)$ the complement of the inverse image is
closed in $Z$, hence closed in $X^2$. This gives a retraction.

The two coordinate maps of $Z$ take the value $r$ only at $(r,r)$.
The [lifting theorem](leading-index-dense-power-retracts.md)
now gives the required retract of $D$.
$\blacksquare$
