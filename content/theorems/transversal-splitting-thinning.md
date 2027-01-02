---
name: 'Thinning infinite sets below the bounding and splitting numbers'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.homogeneous_of_bounds
---
## Statement

Write $\mathfrak b$ and $\mathfrak s$ for the
[bounding and splitting numbers](bounding-dominating-splitting-numbers.md).
Let $(S_n)_{n\in\mathbb N}$ be a sequence of infinite subsets of
a set $X$ and let $\mathcal L$ be a family of subsets of $X$ with
$|\mathcal L|<\min\{\mathfrak b,\mathfrak s\}$.

There are infinite sets $T_n\subseteq S_n$ such that for each
$W\in\mathcal L$, all but finitely many $n$ satisfy
$$
 T_n\subseteq W\quad\text{or}\quad T_n\cap W=\emptyset.
$$
The choice of side may depend on both $n$ and $W$.

## Proof

*Deciding membership within each row.* Fix $n$ and choose an injection
$e_n\colon\mathbb N\to S_n$. The sets
$$
 \{k\in\mathbb N\mid e_n(k)\in W\},\qquad W\in\mathcal L,
$$
form a family of size less than $\mathfrak s$. Hence there is an infinite
$M_n\subseteq\mathbb N$ which none of them splits. List the values
$e_n(k)$ for $k\in M_n$ in increasing order of $k$ as
$a_n(0),a_n(1),\ldots$. For each $W\in\mathcal L$, choose $f_W(n)$
so that membership of $a_n(k)$ in $W$ is constant for $k\ge f_W(n)$.

*Choosing the tails.* Doing this for every $n$ gives fewer than
$\mathfrak b$ functions $f_W\colon\mathbb N\to\mathbb N$. Choose
$g\colon\mathbb N\to\mathbb N$ eventually dominating every $f_W$ and put
$$
 T_n=\{a_n(k)\mid k\ge g(n)\}.
$$
Each $T_n$ is infinite by injectivity. For fixed $W$, whenever
$g(n)\ge f_W(n)$, all points of $T_n$ agree on membership in $W$.
This holds for all but finitely many $n$. $\blacksquare$
