---
name: Small diagonal
aliases: [Hušek small diagonal]
role: secondary
counted: false
lean: (TopologyByExample.SmallDiagonal X)
lean_invariant: TopologyByExample.SmallDiagonal.invariant
forms:
  noun: a small diagonal
  predicate: has a small diagonal
  negation: does not have a small diagonal
  plural: have small diagonals
  plural_negation: do not have small diagonals
---
## Definition

A space $X$ has a **small diagonal** if each uncountable set
$S\subseteq X^2\setminus\Delta_X$ contains an uncountable set $T$
whose closure in $X^2$ misses the diagonal $\Delta_X=\{(x,x):x\in X\}$.

## Motivation

A [$G_\delta$-diagonal](../theorems/gdelta-diagonal-implies-small-diagonal.md)
is small. So is the diagonal of every
[countable space](../theorems/countable-implies-small-diagonal.md).
In a space with a small diagonal, if a family of points converges to
one point in the sense that every neighbourhood of the limit contains
all but countably many terms, then the family takes only
[countably many values](../theorems/small-diagonal-cocountable-limits.md).
This restricts the number of [nontrivial factors in products](../theorems/small-diagonal-product-factors.md).
