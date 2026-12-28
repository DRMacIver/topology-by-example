---
name: A dense set whose infinite subsets meet compact sets infinitely often
kind: general
status: lean
lean: TopologyByExample.pseudocompactSpace_of_dense_compact_intersections
---
## Statement

Suppose a space $X$ has a dense subset $S$ such that for every infinite
$D\subseteq S$ there is a compact $K\subseteq X$ with $D\cap K$ infinite.
Then $X$ is [pseudocompact](../properties/pseudocompact.md).

## Proof

Suppose a continuous function $f:X\to\mathbb R$ is unbounded above.
Each open set $\{x:f(x)>n\}$ meets $S$, so choose $x_n\in S$ with
$f(x_n)>n$. The set of chosen points is infinite since its image is
unbounded. Yet on any compact $K$ the function $f$ has a finite upper
bound, so only finitely many $x_n$ belong to $K$. This contradicts the
assumption. Applying the same argument to $-f$ gives a lower bound as well.
$\blacksquare$
