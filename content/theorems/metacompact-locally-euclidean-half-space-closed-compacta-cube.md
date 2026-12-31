---
name: A non-discrete metacompact space with half-space charts contains an open cube whose compact subsets are closed
kind: general
concerns: {properties: [metacompact, locally-euclidean-half-space, discrete]}
status: lean
lean: TopologyByExample.exists_euclidean_patch_compact_isClosed
---
## Statement

Let $X$ be a [metacompact](../properties/metacompact.md) space that is
[locally a Euclidean half-space](../properties/locally-euclidean-half-space.md)
and not [discrete](../properties/discrete.md). Then for some $n\ge 1$ there are an
open set $W\subseteq X$ and a homeomorphism $\varphi:W\to(-1,1)^n$ such that every
compact subset of $W$ is closed in $X$.

## Proof

A point with a chart of dimension $0$ is isolated. As $X$ is not discrete, some
point has a chart of dimension $n\ge 1$. The image of the chart is a nonempty open
subset of $\mathbb R^{n-1}\times[0,\infty)$, so it contains an open ball of
$\mathbb R^n$. Hence some nonempty open set $B\subseteq X$ is homeomorphic to an open
ball of $\mathbb R^n$.

Every chart domain is open and Hausdorff. Let $\mathcal V$ be a point-finite open
refinement of the cover of $X$ by chart domains. For $k\in\mathbb N$ let $F_k$ be the
set of points of $B$ that lie in at most $k$ members of $\mathcal V$. A point of
$B\setminus F_k$ lies in some $k+1$ members of $\mathcal V$, and their intersection
misses $F_k$, so $F_k$ is closed in $B$. The sets $F_k$ cover $B$. By the Baire
category theorem some $F_k$ has nonempty interior $G$ in $B$.

Choose a point $p\in G$ that lies in the largest possible number of members of
$\mathcal V$, say $V_1,\ldots,V_m$. Every point of the open set
$G\cap V_1\cap\cdots\cap V_m$ lies in these $m$ members and, by maximality, in no
others. Choose an open neighbourhood $W$ of $p$ inside this set that corresponds to
an open cube in $\mathbb R^n$, and rescale to get $\varphi:W\to(-1,1)^n$. Then every
member of $\mathcal V$ that meets $W$ contains $W$.

Let $K\subseteq W$ be compact and $y\in X\setminus K$. Pick $V\in\mathcal V$
containing $y$. If $V$ misses $W$, then $V$ is a neighbourhood of $y$ that misses $K$.
Otherwise $K\subseteq W\subseteq V$. The space $V$ is Hausdorff, so $K$ is closed
in $V$, and $V\setminus K$ is a neighbourhood of $y$ that misses $K$. Hence $K$ is
closed in $X$. $\blacksquare$
