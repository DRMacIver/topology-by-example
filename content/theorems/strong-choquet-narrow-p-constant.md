---
name: 'Continuous maps into narrow P-groups have constant pieces'
kind: general
concerns: {properties: [strongly-choquet, p-space, admits-topological-group-structure]}
status: lean
lean: TopologyByExample.NarrowP.constant_piece
---
## Statement

Let $X$ be [strongly Choquet](../properties/strongly-choquet.md)
and $G$ a Hausdorff [$\omega$-narrow](real-factorization-narrow.md)
topological group which is a [P-space](../properties/p-space.md).
If $e:X\to G$ is continuous, then every nonempty subspace of
$X$ has a nonempty relatively open subset on which $e$ is
constant.

## Proof

Suppose that $S$ is a nonempty subspace with no such subset.
Fix a winning strategy for the second player in the strong
Choquet game. Construct a binary tree of plays against it.

*Choosing the two moves.* Let $B$ be the most recent response,
or $X$ at the root. Its interior meets $S$, since we always
mark points of $S$. Choose $x,y\in S\cap\operatorname{int} B$
with different images. By continuity of
$(a,b)\mapsto e(a)^{-1}e(b)$ and the Hausdorff property, choose
open neighbourhoods $L,R$ of $x,y$ inside $B$ and a symmetric
open identity neighbourhood $U$ such that
$$
e(a)^{-1}e(b)\notin U\qquad(a\in L,\ b\in R).
$$
The two possible next moves are $(x,L)$ and $(y,R)$.

*Separating the branches.* The identity neighbourhoods chosen
at all finite nodes have open intersection $W$ since there are
only countably many nodes. On each infinite branch choose a
point common to the first player's moves, using the winning
strategy. These points need not lie in $S$. The first split
between two branches guarantees that their chosen points have
images $u,v$ with $u^{-1}v\notin W$.

Take an open identity neighbourhood $V$ with $V^{-1}V\subseteq W$.
Each left translate of $V$ contains at most one branch image.
Countably many such translates cover $G$, yet the tree has
uncountably many branches. This is a contradiction. $\blacksquare$
