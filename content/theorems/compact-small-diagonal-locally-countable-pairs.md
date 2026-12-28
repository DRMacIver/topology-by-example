---
name: Locally countable sets of off-diagonal pairs
kind: general
concerns:
  properties: [compact, small-diagonal, countable]
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_cover
---
## Statement

Let $X$ be [compact](../properties/compact.md) with a
[small diagonal](../properties/small-diagonal.md). Suppose
$S\subseteq X^2\setminus\Delta_X$ and each off-diagonal point
has a neighbourhood in $X^2$ meeting $S$ in a countable set.
Then $S$ is countable.

## Proof

If $S$ were uncountable, there would be an uncountable
$T\subseteq S$ whose closure misses the diagonal. This closure
is compact, so finitely many of the given neighbourhoods cover
it. Each meets $T$ in a countable set, a contradiction. $\blacksquare$
