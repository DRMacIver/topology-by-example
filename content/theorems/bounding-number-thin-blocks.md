---
name: 'Choosing a sparse subsequence for fewer than $\mathfrak b$ families of finite sets'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Sparse.thin_partitions
---
## Statement

Let $|I|<\mathfrak b$, where $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md).
For each $i\in I$ let $(F_{i,n})_{n\in\mathbb N}$ be a sequence of
pairwise disjoint finite subsets of $\mathbb N$.

There is a strictly increasing $v:\mathbb N\to\mathbb N$ such that
for each $i\in I$,
$$
 |F_{i,n}\cap v[\mathbb N]|\le 1
 \qquad\text{for all sufficiently large }n.
$$

## Proof

For each $i$ let $b_i(k)$ be the largest member of the unique
$F_{i,n}$ containing $k$, putting $b_i(k)=k$ if there is none.
Choose $g:\mathbb N\to\mathbb N$ eventually dominating every $b_i$.
This is possible by the definition of $\mathfrak b$. Set
$$
 v(0)=0,\qquad v(j+1)=1+\max\{v(j),g(v(j))\}.
$$

Fix $i$ and choose $N$ with $b_i(k)\le g(k)$ whenever $k\ge N$.
Only finitely many $F_{i,n}$ contain an integer below $N$, by
disjointness. In any other $F_{i,n}$ containing $v(j)$, every
member is at most $b_i(v(j))\le g(v(j))<v(j+1)$. Hence such a
set contains at most one term of $v$. $\blacksquare$
