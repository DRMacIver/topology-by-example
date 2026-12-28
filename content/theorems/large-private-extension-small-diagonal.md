---
name: Small diagonals of large private extensions
kind: transfer
operator: large-private-extension
rule: iff-all
property: small-diagonal
status: lean
lean: TopologyByExample.LargePrivateExtension.smallDiagonal_iff
---
## Statement

The [large private extension](../operators/large-private-extension.md)
of $X$ has a [small diagonal](../properties/small-diagonal.md)
if and only if $X$ does.

## Proof

The property passes to subspaces, since the closure of a set of pairs
in the smaller square is the trace of its closure in the larger one.

Conversely, suppose $X$ has a small diagonal. Take an uncountable
set of off-diagonal pairs in the extension. If uncountably many pairs
lie in $i(X)^2$, thin them to an uncountable set whose closure there
avoids the diagonal. This also works in the full square, since $i(X)$
is closed.

Otherwise select $\aleph_1$ pairs each with a leaf as at least one
coordinate. The leaves occurring in these pairs form a closed set
since there are at most $\aleph_1\le\mathfrak c$ of them. The square
of its complement is an open neighbourhood of every $(i(x),i(x))$
that misses all the selected pairs. Every remaining diagonal point
is isolated in the square. Thus the closure of the selected pairs
misses the entire diagonal. $\blacksquare$
