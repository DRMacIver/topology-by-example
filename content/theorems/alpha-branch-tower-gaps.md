---
name: 'Common gaps for the ranges of a generalised tower'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.GeneralizedTower.common_gaps
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md).
Identify a point of [Cantor space](../spaces/cantor-set/index.md)
$2^{\mathbb N}$ with its *support*, the set of coordinates at
which it is $1$. Put
$$
Y=\{x[\mathbb N]:x\in X\},\qquad
L=\mathrm{Fin}\cup Y,
$$
where $\mathrm{Fin}$ consists of all finite subsets of $\mathbb N$.

For every $g:\mathbb N\to\mathbb N$ there are an infinite
$K\subseteq\mathbb N$ and a countable $E\subseteq Y$ such that
for each $z\in L\setminus E$,
$$
z\cap[k,g(k))=\emptyset
\quad\text{for all sufficiently large }k\in K.
$$

## Proof

Starting with $a(0)=0$, put
$$
a(j+1)=1+\max\{a(j),g(a(j))\}.
$$
This sequence is strictly increasing. By the tower hypothesis
there are an infinite $U\subseteq\mathbb N$ and a countable
$C\subseteq X$ such that each $x\in X\setminus C$ has only
finitely many values in
$$
\bigcup_{j\in U}[a(j),a(j+1)).
$$
Take $K=a[U]$ and $E=\{x[\mathbb N]:x\in C\}$.

For $k=a(j)$ with $j\in U$, the interval $[k,g(k))$ lies in
$[a(j),a(j+1))$. Each $z\in Y\setminus E$ therefore meets the
union of these intervals in only finitely many points. The same
holds for every finite $z$. All sufficiently large $k\in K$
exceed every such point for the given $z$. $\blacksquare$
