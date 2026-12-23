---
name: Complete Bernstein spaces over spaces with at least two points are of first category
kind: general
status: lean
lean: TopologyByExample.CompleteBernsteinSpace.isMeagre_univ
concerns:
  spaces: [balogh-bernstein-space]
---
## Statement

Let $P$ be [Bernstein's connected set](../spaces/bernstein-connected-set/index.md), and choose $p_0,p_1\in P$ of first coordinates $0$ and $1$. The *complete Bernstein space* $B(X)$ over a space $X$ is obtained from $X$ by attaching, for each ordered pair $e=(x,y)$ of distinct points of $X$, a copy $P_e$ of $P$ with $p_0$ identified with $x$ and $p_1$ with $y$. Apart from these identifications the copies are disjoint. The points of $X$ are the *vertices* of $B(X)$, the copies $P_e$ are its *edges*, and $x$ and $y$ are the *endpoints* of $P_{(x,y)}$. A set $W\subseteq B(X)$ is open if $W\cap X$ is open in $X$, the inverse image of $W$ in each $P_e$ is open, and each $x\in W\cap X$ has an open neighbourhood $U\subseteq W\cap X$ in $X$ such that $P_{(y,z)}\subseteq W$ for all distinct $y,z\in U$. The [complete Bernstein space over Balogh's Dowker space](../spaces/balogh-bernstein-space/index.md) is an example.

If $X$ has at least two points, then $B(X)$ is meagre in itself. So it is not of [second category](../properties/second-category.md).

## Proof

For an edge $e$ let $P_e^\circ$ be the set of points of $P_e$ other than its two endpoints. A subset of $P_e^\circ$ that is open in $P_e$ is open in $B(X)$, because it contains no vertex and no point of any other edge.

*The vertex set is nowhere dense.* The set $X$ is closed in $B(X)$, since its complement is the union of the open sets $P_e^\circ$. Let $W$ be an open set that contains a vertex $x$, and choose a vertex $y\ne x$. The inverse image of $W$ in $P_{(x,y)}$ is an open subset of $P$ containing $p_0$. The space $P$ is [connected](../spaces/bernstein-connected-set/connected.md), Hausdorff and has more than one point, so it [has no isolated points](connected-t1-has-isolated-point-implies-subsingleton.md). So every nonempty open subset of $P$ is infinite, and $W$ contains a point of $P_{(x,y)}^\circ$. So $X$ has empty interior.

*The edges.* The space $P$ is [meagre in itself](../spaces/bernstein-connected-set/second-category.md). Write $P=\bigcup_{k\in\mathbb N}N_k$ with every $N_k$ nowhere dense in $P$, and let $E_k\subseteq B(X)$ consist of the points of all the sets $P_e^\circ$ that correspond to points of $N_k$. Let $W$ be a nonempty open subset of $B(X)$. By the first step, $W$ meets $P_e^\circ$ for some edge $e$. The set $W\cap P_e^\circ$ corresponds to a nonempty open subset of $P$, which contains a nonempty open set $G$ that misses $N_k$. The copy of $G$ in $P_e^\circ$ is a nonempty open subset of $W$ that misses $E_k$. So $E_k$ is nowhere dense.

Thus $B(X)=X\cup\bigcup_{k\in\mathbb N}E_k$ is a countable union of nowhere dense sets. $\blacksquare$
