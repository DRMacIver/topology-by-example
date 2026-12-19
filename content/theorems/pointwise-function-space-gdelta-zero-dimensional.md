---
name: A $G_\delta$ point detects a separable zero-dimensional domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.zero-dimensional, ~result.gdelta-points, arg1.separable, arg2.subsingleton]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.separable_of_gdeltaPoints_of_zeroDimensional
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md) and
let $Y$ have at least two points. If every point of the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is a [$G_\delta$ point](../properties/gdelta-points.md),
then $X$ is [separable](../properties/separable.md).

## Proof

It suffices that a single $f$ be a $G_\delta$ point. Write
$\{f\}=\bigcap_n U_n$ with each $U_n$ open. For each $n$ there is a
finite set $F_n\subseteq X$ such that every continuous function
agreeing with $f$ on $F_n$ belongs to $U_n$.

If $x$ is outside the closure of $\bigcup_n F_n$, choose a clopen
neighbourhood $W$ of $x$ disjoint from that union. Change $f$ on
$W$ to a constant value different from $f(x)$. The new function is
continuous and belongs to every $U_n$, contradicting the choice of
the $U_n$. Thus $\bigcup_n F_n$ is a countable dense set. $\blacksquare$
