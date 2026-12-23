---
name: Complete Bernstein spaces that are not weakly locally compact
kind: general
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness.completeBernsteinSpace_not_weaklyLocallyCompactSpace
concerns:
  spaces: [balogh-bernstein-space]
---
## Statement

Let $P$ be [Bernstein's connected set](../spaces/bernstein-connected-set/index.md), and choose $p_0,p_1\in P$ of first coordinates $0$ and $1$. The *complete Bernstein space* $B(X)$ over a space $X$ is obtained from $X$ by attaching, for each ordered pair $e=(x,y)$ of distinct points of $X$, a copy $P_e$ of $P$ with $p_0$ identified with $x$ and $p_1$ with $y$. Apart from these identifications the copies are disjoint. The points of $X$ are the *vertices* of $B(X)$, the copies $P_e$ are its *edges*, and $x$ and $y$ are the *endpoints* of $P_{(x,y)}$. A set $W\subseteq B(X)$ is open if $W\cap X$ is open in $X$, the inverse image of $W$ in each $P_e$ is open, and each $x\in W\cap X$ has an open neighbourhood $U\subseteq W\cap X$ in $X$ such that $P_{(y,z)}\subseteq W$ for all distinct $y,z\in U$. The [complete Bernstein space over Balogh's Dowker space](../spaces/balogh-bernstein-space/index.md) is an example.

If $X$ is infinite and [Hausdorff](../properties/t2.md), then $B(X)$ is not [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

*There are a point $x\in X$ and an infinite closed set $F\subseteq X\setminus\{x\}$.* Otherwise the complement of every nonempty open subset of $X$ is finite. Two distinct points have disjoint open neighbourhoods $U$ and $V$, and then $X=(X\setminus U)\cup(X\setminus V)$ is finite, a contradiction.

Suppose that $x$ has a compact neighbourhood $K$ in $B(X)$, and let $W$ be an open set with $x\in W\subseteq K$. Let $y\in F$. The inverse image of $W$ in $P_{(x,y)}$ is an open subset of $P$ containing $p_0$. The space $P$ is [connected](../spaces/bernstein-connected-set/connected.md), Hausdorff and has more than one point, so it [has no isolated points](connected-t1-has-isolated-point-implies-subsingleton.md). So every nonempty open subset of $P$ is infinite, and $W$ contains a point $s_y$ of $P_{(x,y)}$ that is not an endpoint.

*Every subset $S'$ of $S=\{s_y:y\in F\}$ is closed in $B(X)$.* The complement of $S'$ contains $X$, and its inverse image in each edge omits at most one point. Let $z$ be a vertex. If $z\ne x$, then $X\setminus\{x\}$ is an open neighbourhood of $z$, and no edge with both endpoints in it meets $S$. If $z=x$, then the same holds for $X\setminus F$. So the complement of $S'$ is open.

Hence $S$ is an infinite closed discrete subset of the compact set $K$, which is impossible. $\blacksquare$
