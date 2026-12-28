---
name: Small diagonals of discrete tail extensions
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: small-diagonal
status: lean
lean: TopologyByExample.DiscreteTailExtension.smallDiagonal_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$
has a [small diagonal](../properties/small-diagonal.md) if and only if $X$ does.

## Proof

Suppose $X$ has a small diagonal. Take an uncountable set of pairs
of distinct points of the extension. If uncountably many pairs consist
of roots, apply the hypothesis to them. The square of the roots is
closed, so the resulting uncountable subset has closure missing the
diagonal even in the square of the extension.

Otherwise, uncountably many pairs have a leaf in a fixed row in a fixed
coordinate. The row is closed, so this remains true throughout the
closure of that subfamily. Every diagonal point with this coordinate
in the row is isolated and hence absent from the closure.

Conversely, a small diagonal restricts to a small diagonal on the roots,
since taking the relative closure cannot add diagonal points.
$\blacksquare$
