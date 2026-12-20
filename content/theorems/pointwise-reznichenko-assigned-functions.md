---
name: Groupable ω-subcovers from assigned functions
kind: general
concerns:
  properties: [reznichenko, t1]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.groupable_of_reznichenko
---
## Statement

Suppose $a,b$ are distinct points of a [$T_1$ space](../properties/t1.md)
$Y$ and the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [Reznichenko property](../properties/reznichenko.md).
Let $\mathcal U$ be an open $\omega$-cover of $X$ and assign each
$U\in\mathcal U$ one continuous function $g_U:X\to Y$ equal to $b$
outside $U$. Suppose every finite subset of $X$ admits a $g_U$
equal to $a$ throughout that subset. Then $\mathcal U$ contains a
[groupable ω-subcover](../properties/omega-choose-groupable.md).

## Proof

The constant $a$ lies in the pointwise closure of the family of assigned
functions, since any finite list of values of that constant is matched
by one of them. Each $U$ is proper, so the constant itself is absent.

Apply the Reznichenko property to obtain pairwise disjoint finite
blocks of functions. After discarding finitely many initial blocks
they are all nonempty, by taking the whole space as neighbourhood.
For each function occurring in these blocks choose a representative
$U$ once and for all. Distinct functions have distinct representatives,
since each $U$ was assigned just one function.

For a finite $F\subseteq X$, the requirement $g(x)\ne b$ for every
$x\in F$ defines an open neighbourhood of the constant $a$. Every
sufficiently late block contains a function in it, whose representative
therefore contains $F$. The blocks of representatives give the required
grouping. $\blacksquare$
