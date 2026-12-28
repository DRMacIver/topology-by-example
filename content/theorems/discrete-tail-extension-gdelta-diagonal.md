---
name: '$G_\delta$-diagonals of discrete tail extensions'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: gdelta-diagonal
status: lean
lean: TopologyByExample.DiscreteTailExtension.gdeltaDiagonal_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$
has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md) if and only if $X$ does.

## Proof

The roots form a $G_\delta$ as the intersection of the open tails $T_n$.
If the diagonal of $X$ is a $G_\delta$, its preimage under the square
of the projection is a $G_\delta$. Intersect with the square of the
roots to obtain the diagonal of the roots. Adjoining the open set of
diagonal pairs of leaves still gives a $G_\delta$.

Conversely, restrict a $G_\delta$ representation of the diagonal of
the extension to the square of the roots. $\blacksquare$
