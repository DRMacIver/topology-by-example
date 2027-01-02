---
name: 'One good set containing tails of rows with finite sections'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Band.finite_sections
---
## Statement

Let $(f_i)_{i<\mathfrak b}$ be a
[fast dominating scale](transversal-fast-scale.md).
A set $A\subseteq\mathbb N^3$ is
[good](transversal-band-topology.md) if for every $i$ and all
sufficiently large $n$,
$$
 (n,k,m)\in A,\quad k\le f_i(n)\quad\Longrightarrow\quad m\le f_i(n+1).
$$
Write $A(n,k)=\{m\mid (n,k,m)\in A\}$ for its section at $(n,k)$.

Suppose $(S_r)_{r\in\mathbb N}$ is a sequence of good sets and every
$S_r(n,k)$ is finite. Then there is a good set $B$ such that
$S_r\setminus B$ is finite for every $r$.

## Proof

We bound the last coordinates to handle all sufficiently late
members of the scale. For the earlier members we bound the
thresholds as functions of the row index.

*Late members.* Choose $g(n,k)$ bounding every $m$ in
$$
 \bigcup_{r\le n+k} S_r(n,k).
$$
This is a finite union of finite sections. By fast growth there is
an $i$ such that for each $j\ge i$, eventually in $n$ we have
$g(n,k)\le f_j(n+1)$ whenever $k\le f_j(n)$.

*Early members.* For each $j<i$ and each $r$, choose $N_j(r)$
such that the test at $j$ holds in $S_r$ for all $n\ge N_j(r)$.
There are fewer than $\mathfrak b$ functions $N_j$, so the
[definition of $\mathfrak b$](bounding-dominating-splitting-numbers.md)
gives an $H:\mathbb N\to\mathbb N$ with $N_j\le^* H$ for every $j<i$.

*Choosing the tails.* Form $B$ by taking from each $S_r$ all
points $(n,k,m)$ with
$$
 r\le n+k
 \quad\text{and}\quad
 \bigl(n\ge H(r)\ \text{or}\ k>f_i(n)\bigr).
$$
For fixed $r$, only finitely many pairs $(n,k)$ have $n+k<r$.
There are also only finitely many with $n<H(r)$ and $k\le f_i(n)$.
The sections at these pairs are finite, so $S_r\setminus B$ is finite.

*Checking goodness.* Every point of $B$ has $m\le g(n,k)$, which
gives the test at each $j\ge i$. Fix $j<i$. For all sufficiently
large $n$ we have $f_j(n)<f_i(n)$. Thus a retained point from
$S_r$ with $k\le f_j(n)$ must have $n\ge H(r)$. For all but
finitely many $r$ this gives $n\ge N_j(r)$, so $m\le f_j(n+1)$.
Increase the threshold for $n$ to cover the finitely many remaining
values of $N_j(r)$. Then for all $n$ beyond it the bound on $m$
holds for every point of $B$ with $k\le f_j(n)$.
$\blacksquare$
