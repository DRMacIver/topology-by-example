---
name: 'A diagonal selection when tower points may miss early rows'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.GeneralizedTower.diagonal
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md).
Identify subsets of $\mathbb N$ with their characteristic functions
in [Cantor space](../spaces/cantor-set/index.md). Write
$Y=\{x[\mathbb N]:x\in X\}$ and $L=\mathrm{Fin}\cup Y$, where
$\mathrm{Fin}$ consists of all finite subsets of $\mathbb N$.

Let $U_{n,i}$ be open in $2^{\mathbb N}$ for $n,i\in\mathbb N$.
Suppose that

* for every $z\in\mathrm{Fin}$ and every $n$, one has
  $z\in U_{n,i}$ for all sufficiently large $i$,
* for every $z\in Y$ and all sufficiently large $n$, one has
  $z\in U_{n,i}$ for all sufficiently large $i$.

Then there is $p:\mathbb N\to\mathbb N$ such that each $z\in L$
belongs to $U_{n,p(n)}$ for all sufficiently large $n$.

## Proof

We choose one family of intervals for all rows, then use the
freedom to start the intervals arbitrarily late to cover the
exceptional points.

*Open sets containing all points with a given gap.* Fix $n,k$.
There are only finitely many subsets of $[0,k)$. Choose
$i(n,k)\ge k$ so that $U_{n,i(n,k)}$ contains every one of them.
By openness, about each of these points there is a cylinder
contained in $U_{n,i(n,k)}$ and determined by an initial segment.
Choose $\ell(n,k)>k$ at least as large as all these lengths.
If $z$ misses $[k,\ell(n,k))$, it agrees with $z\cap[0,k)$
through the first $\ell(n,k)$ coordinates. Hence it belongs to
$U_{n,i(n,k)}$.

*One set of starting points.* Put
$$
g(k)=\max_{n\le k}\ell(n,k).
$$
The [common gaps](alpha-branch-tower-gaps.md) for $g$ give an
infinite $K\subseteq\mathbb N$ and a countable $E\subseteq Y$.
For every $z\in L\setminus E$ and all sufficiently large $k\in K$,
the point $z$ misses $[k,g(k))$. It therefore belongs to
$U_{n,i(n,k)}$ for every $n\le k$.

*Covering the exceptional points.* For $z\in E$ let $b_z(n)$
be the least $b$ such that $z\in U_{n,i}$ whenever $i\ge b$.
Set $b_z(n)=0$ if no threshold exists. For each $z$ this last
case occurs in only finitely many rows. The countably many
functions $b_z$ have a
[common eventual bound](bounding-dominating-splitting-numbers.md)
$d$.

For each $n$ choose $k_n\in K$ with $k_n\ge\max\{n,d(n)\}$ and
put $p(n)=i(n,k_n)$. For $z\in E$, eventually the threshold
exists and $p(n)\ge k_n\ge d(n)\ge b_z(n)$. For
$z\in L\setminus E$ the gap argument applies eventually since
$k_n\ge n$. Both cases give the required membership. $\blacksquare$
