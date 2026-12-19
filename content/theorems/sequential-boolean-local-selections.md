---
name: Local selections from clopen families
kind: general
concerns:
  properties: [sequential]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.local_clopen_selections
---
## Statement

Suppose $X$ admits decreasing clopen sets $U_n$ with nonopen
intersection and that the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,2)$ for the discrete space $2=\{0,1\}$ is
[sequential](../properties/sequential.md).

Let $W_{n,m}$ be clopen subsets of $X$, indexed by $n,m\in\mathbb N$.
Suppose that for each $n$ every finite subset of $X$ lies in some
$W_{n,m}$. For each $x\in X$ there are a clopen neighbourhood $H$
of $x$ and indices $a_k\ge k$ and $b_k$ such that every $y\in H$
belongs to $W_{a_k,b_k}$ for all sufficiently large $k$.

## Proof

Put $I=\bigcap_n U_n$ and take $p\in I$ outside its interior.
Every neighbourhood of $p$ meets $E_n=U_n\setminus I$ for each $n$,
since its intersection with $U_n$ is still a neighbourhood of $p$.
Each point of $X$ lies in only finitely many $E_n$.

Fix $x$ and omit the first few rows so that $x$ lies in none of the
remaining $E_n$. In each row retain only those $W_{n,m}$ containing
both $p$ and $x$. The row still covers every finite set in a single
member, by adjoining $p$ and $x$ to the finite set first. Reindex the
remaining members by $\mathbb N$, with repetitions if needed.

For each remaining $n$ choose $r_n$ with $U_n\setminus U_{r_n}$
nonempty. Let $v_{n,m}$ be the characteristic function of the clopen set
$$
W_{n,m}\setminus\bigl(U_n\setminus U_{r_n+m}\bigr).
$$
It takes value one at $p$ and $x$ and is never identically one.

Each row of functions is closed in $C_p(X,2)$. Indeed, a closure point
$g$ of row $n$ takes value one at $p$, so by continuity it takes value
one at some $y\in E_n$. But $y$ lies in $U_n\setminus U_{r_n+m}$ for
all sufficiently large $m$. Thus the neighbourhood prescribing value
one at $y$ meets only finitely many entries of the row. This finite
set is closed, so it contains $g$.

The union of the rows has the constant one in its closure. Given
a finite set, choose $n$ so large that the set misses $E_n$, then
$m$ so that $W_{n,m}$ contains it. The modification occurs only in
$E_n$, so $v_{n,m}$ is one on the finite set.

By sequentiality some sequence in this union converges to a function
$h$ outside the union. Its row indices tend to infinity, since every
finite union of rows is closed. Pass to a subsequence $v_{a_k,b_k}$
with $a_k\ge k$. The set $H=h^{-1}(1)$ is a clopen neighbourhood
of $x$. For $y\in H$ the selected functions eventually take value
one at $y$, so $y\in W_{a_k,b_k}$ eventually. Returning to the
original column indices gives the desired selections. $\blacksquare$
