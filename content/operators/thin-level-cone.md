---
name: Thin level cone
arity: 1
lean: "TopologyByExample.LevelCone TopologyByExample.ThinLevels {arg1}"
notation: '\Lambda({arg1})'
phrase: the thin level cone over {arg1}
---
## Definition

Let $S$ be the set of all sequences $y=(y_0,y_1,\dots)$ of natural numbers that are constant from some index on. The *level* $\ell(y)$ of $y$ is its eventual value. The set $S$ is countable, and for every $m$ the sequences of level $m$ are dense in $S$ for pointwise convergence. A neighbourhood of a point $y\in S$ is a set that contains, for some $k$, the following points $z$ with $z_i=y_i$ for all $i<k$: those with $\ell(z)=\ell(y)$ if $\ell(y)$ is even, and those with $|\ell(z)-\ell(y)|\le 1$ if $\ell(y)$ is odd. The set of these points $z$ is open, because the levels next to an odd level are even. This topology is finer than the topology of pointwise convergence.

The **thin level cone** over a space $X$ is the set
$$
\Lambda(X)=\{\infty\}\cup(X\times S),
$$
where $\infty$ is a new point, the *apex*. A set $U\subseteq \Lambda(X)$ is open if $U\cap(X\times S)$ is open in the product and, whenever $\infty\in U$, there is an $n$ such that $U$ contains all points $(x,y)$ with $\ell(y)\ge 2n$.

## Notes

Write $S_{\ge m}$ for the set of all $y\in S$ with $\ell(y)\ge m$. The proofs of the properties of the cone use the following facts.

1. The set $S_{\ge 2n}$ is open, and $S_{\ge 2n+1}$ is closed. Indeed, a point $y$ of even level has a neighbourhood in which all points have the level $\ell(y)$, and a point $y$ of odd level has one in which all levels are at least $\ell(y)-1$ and at most $\ell(y)+1$. If $\ell(y)$ is odd and at least $2n$, then $\ell(y)-1\ge 2n$, and if it is odd and at most $2n$, then $\ell(y)+1\le 2n$. So $S_{\ge 2n}$ and the complement of $S_{\ge 2n+1}$ contain a neighbourhood of each of their points.
2. Each point of level $2n+1$ lies in the closure of $S_{\ge 2n+2}$, since the sequences of level $2n+2$ are dense for pointwise convergence.
3. If $W\subseteq S$ is open and contains $S_{\ge 2n+1}$, then $\overline W$ contains every point $y$ of level $2n$. Indeed, let $k$ be given, and choose $z$ of level $2n+1$ with $z_i=y_i$ for $i<k$. The set $W$ is a neighbourhood of $z$, so it contains a point $w$ of level $2n$ with $w_i=z_i=y_i$ for $i<k$.
4. The space $S$ is second countable and has no isolated point. Its topology is finer than a metrizable totally disconnected one, so it is Urysohn and totally disconnected.
5. The space $S$ is semiregular. To see this, let $V$ be one of the basic neighbourhoods above, for a point $y$ and an index $k$. Every point of $\overline V$ agrees with $y$ below $k$. Let $p$ be a point of $\overline V$ that is not in $V$, and let $m$ be its level. Then $m$ does not occur as a level in $V$. A point of even level has a neighbourhood in which all points have the same level, so $m$ is odd, and $m-1$ or $m+1$ occurs in $V$. Only one of them does, because the levels in $V$ are $\ell(y)$ and, if $\ell(y)$ is odd, the two adjacent ones. Each neighbourhood of $p$ contains points of both levels $m-1$ and $m+1$. Those of the level that does not occur in $V$ are not in $\overline V$, since this level is even. So $p$ is not in the interior of $\overline V$, and this interior is contained in $V$.

The product $X\times S$ is an open subspace of $\Lambda(X)$. The points $(x,y)$ with $\ell(y)\ge 2n$ form, with the apex, a countable neighbourhood base at the apex. For each $y\in S$ the set $X\times\{y\}$ is a closed copy of $X$ in $\Lambda(X)$.

For nonempty $X$ the cone is [strongly connected](../theorems/thin-level-cone-strongly-connected.md) but [not regular](../theorems/thin-level-cone-not-regular.md). It is [Hausdorff, Urysohn or semiregular](../theorems/thin-level-cone-separation.md) if and only if $X$ has the same property. The same is true of [first countability, second countability and countable tightness](../theorems/thin-level-cone-bases.md), and of the [Lindelöf property, σ-compactness and metacompactness](../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../theorems/thin-level-cone-category.md). The [thick level cone](thick-level-cone.md) uses more sequences, and it is of the [second category](../theorems/thick-level-cone-category.md) whenever $X$ is.
