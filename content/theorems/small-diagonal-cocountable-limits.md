---
name: Convergence outside countably many exceptions
kind: general
concerns: {properties: [small-diagonal, countable]}
status: lean
lean: TopologyByExample.SmallDiagonal.countable_range_of_tendsto
---
## Statement

Let $(x_i)_{i\in I}$ be a family of points of a space $X$ with a
[small diagonal](../properties/small-diagonal.md). Suppose that every neighbourhood of some $x\in X$ contains $x_i$
for all but countably many $i\in I$. Then $\{x_i:i\in I\}$ is countable.

## Proof

Otherwise the pairs $(x_i,x)$ with $x_i\ne x$ form an uncountable
set. Choose an uncountable subset $T$ whose closure misses the diagonal.
The complement of $\overline T$ is an open neighbourhood of $(x,x)$,
so it contains $(x_i,x)$ for all but countably many indices. This
contradicts uncountability of $T$. $\blacksquare$
