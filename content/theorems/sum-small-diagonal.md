---
name: Small diagonals of disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: small-diagonal
status: lean
lean: TopologyByExample.SmallDiagonal.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a [small diagonal](../properties/small-diagonal.md)
if and only if $X$ and $Y$ have [small diagonals](../properties/small-diagonal.md).

## Proof

Each summand inherits the property by
[continuous injection](small-diagonal-injections.md). Conversely, the
square of the sum has four clopen pieces. An uncountable family of
off-diagonal pairs contains uncountably many pairs in a single piece.
In a mixed piece the entire piece misses the diagonal. In $X^2$ or
$Y^2$, apply the hypothesis in the corresponding summand. Its square is
closed, so taking the closure in the full square adds no further points. $\blacksquare$
