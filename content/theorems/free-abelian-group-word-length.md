---
name: Word length as a norm in the free abelian topological group
kind: general
concerns:
  operators: [free-abelian-topological-group]
  properties: [tychonoff-space]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.norm_evaluation
---
## Statement

Let $X$ be [Tychonoff](../properties/tychonoff-space.md). Write an
element of the [free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$ as $g=\sum_{x\in S}a_x\iota(x)$ with $S$ finite and $a_x\in\mathbb Z$.
The shortest word for $g$ in the generators and their inverses has length
$$
\sum_{x\in S}|a_x|=\lVert T_g\rVert,
$$
where $T_g$ is the [functional on bounded continuous real functions](free-group-bounded-evaluations.md)
given by $T_g(f)=\sum_{x\in S}a_x f(x)$. For each $n$, the set $W_n$
of elements of length at most $n$ is closed.

## Proof

Each generator and each inverse gives a functional of norm at most one.
The triangle inequality therefore bounds $\lVert T_g\rVert$ by the length
of any word for $g$. Expanding the coefficients gives a word of length
$\sum_{x\in S}|a_x|$.

Prescribe $f(x)=1$ when $a_x\ge 0$ and $f(x)=-1$ otherwise on $S$.
By [finite interpolation](pointwise-function-space-interpolation.md)
these values extend to a continuous real function. Replacing its values
$t$ by $\max(-1,\min(1,t))$ gives $\lVert f\rVert\le 1$ while leaving
the prescribed values unchanged. Thus $T_g(f)=\sum_{x\in S}|a_x|$,
which proves equality throughout. Now $W_n$ is the closed set where
$\lVert T_g\rVert\le n$. $\blacksquare$
