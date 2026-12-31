---
name: Bounding covering dimension by factoring real functions
kind: general
concerns: {properties: [normal, finite-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.ChartGood.dimension_of_factor
---
## Statement

Let $X$ be [normal](../properties/normal.md) and $n\ge0$. Suppose
that for every $m\ge0$ and continuous map $f:X\to\mathbb R^m$,
there exist a space $Y$ of [covering dimension](../properties/dim-at-most-one.md) at most $n$ and
continuous maps $q:X\to Y$ and $g:Y\to\mathbb R^m$ with
$f=g\circ q$ and $g(Y)=f(X)$. Then $\dim X\le n$.

## Proof

Given a finite open cover $(U_i)_{i<m}$ of $X$, use normality to
find an open cover $(V_i)_{i<m}$ with $\overline{V_i}\subseteq U_i$.
Choose continuous functions $f_i:X\to\mathbb R$ equal to one on
$\overline{V_i}$ and zero outside $U_i$. Factor $f=(f_i)_{i<m}$
as in the hypothesis.

Since $0\notin f(X)=g(Y)$, the sets $W_i=\{y:g_i(y)\ne0\}$ form
an open cover of $Y$. Shrink it to an open cover in which each
point belongs to at most $n+1$ members. Pulling the shrinking back
along $q$ gives such a cover of $X$ subordinate to the original
one, since $q^{-1}(W_i)=\{f_i\ne0\}\subseteq U_i$. $\blacksquare$
