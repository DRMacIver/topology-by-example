---
name: Small diagonals in Q-spaces
kind: implication
hypotheses: [every-subset-gdelta]
conclusion: small-diagonal
status: lean
lean: TopologyByExample.EverySubsetGDelta.smallDiagonal
---
## Statement

Every [Q-space](../properties/every-subset-gdelta.md) has a
[small diagonal](../properties/small-diagonal.md).

## Proof

From an uncountable set of pairs off the diagonal of $X$, choose
$\aleph_1$ pairs. At most $\aleph_1$ points occur as coordinates of
these pairs, so we can label them by distinct subsets of $\mathbb N$.
Give the other points arbitrary labels.

The relation of having the same label is a $G_\delta$ in $X^2$ by
the [countable coding argument](every-subset-gdelta-cardinality-at-most-c-imply-gdelta-diagonal.md).
It contains the diagonal and misses all the chosen pairs. Thus the
chosen pairs lie in a countable union of closed sets missing the
diagonal. One of those closed sets contains uncountably many of the
pairs, and it contains their closure as well. $\blacksquare$
