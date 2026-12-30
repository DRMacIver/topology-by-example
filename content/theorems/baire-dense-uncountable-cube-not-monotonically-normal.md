---
name: A Baire dense subspace of an uncountable discrete cube fails monotone normality
kind: general
concerns: {properties: [baire, monotonically-normal, zero-dimensional]}
status: lean
lean: TopologyByExample.DenseCube.not_monotonicallyNormal
---
## Statement

Let $I$ be uncountable and $D$ a discrete space with at least two
points. A dense [Baire](../properties/baire.md) subspace $S$ of
$D^I$ cannot be [monotonically normal](../properties/monotonically-normal.md).

## Proof

Write $[x,F]$ for the set of points of $S$ agreeing with $x$ on the
finite set $F\subseteq I$. Two such cylinders meet whenever their
requirements agree on their common coordinates, by density of $S$.

Suppose $m$ is a monotone normality operator. For each $x\in S$
and $i\in I$ put $U(x,i)=[x,\{i\}]$. Choose a finite set $F(x,i)$
such that
$$
[x,F(x,i)]\subseteq m(x,U(x,i)).
$$
Fix $x$. By the [Δ-system lemma](finite-delta-system.md) there are distinct $i_0,i_1,\ldots$
such that the $F(x,i_n)$ meet pairwise in a fixed root $R$.

For every $N$ the open set
$$
\bigcup_{n\ge N}\{y\in S:y(i_n)\ne x(i_n)\}
$$
is dense. Indeed, given any cylinder, choose $i_n$ outside its finite
support and prescribe a value different from $x(i_n)$. By the Baire
property there is $y\in[x,R]$ differing from $x$ on infinitely many
of the $i_n$.

Choose one coordinate $j$ of disagreement. The finite set $F(y,j)$
meets only finitely many of the disjoint sets $F(x,i_n)\setminus R$.
Choose another coordinate $i_n$ of disagreement with
$F(y,j)\cap F(x,i_n)\subseteq R$. As $x$ and $y$ agree on $R$, the
two smaller cylinders meet. The operator then requires $x\in U(y,j)$
or $y\in U(x,i_n)$. Each contradicts the choice of coordinate.
$\blacksquare$
