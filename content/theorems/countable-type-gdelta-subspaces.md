---
name: Countable type in $G_\delta$ subspaces
kind: general
concerns:
  properties: [regular, t2, countable-type]
status: lean
lean: TopologyByExample.CountableTypeSpace.gδ
---
## Statement

Every $G_\delta$ subspace of a [regular](../properties/regular.md)
[Hausdorff](../properties/t2.md) space
[of countable type](../properties/countable-type.md) is of countable type.

## Proof

Write $X=\bigcap_n G_n$ with each $G_n$ open in the ambient space $Y$.
Let $K\subseteq X$ be compact and choose a compact set $L$ in $Y$
containing $K$ with a countable outer base $(B_n)$ of open sets.

Put $V_0=Y$. By regularity and compactness, successively choose open
neighbourhoods $V_{n+1}$ of $K$ such that
$$
\overline{V_{n+1}}\subseteq V_n\cap G_n\cap B_n.
$$
Indeed, shrink about each point of $K$ and take a finite union.
The intersection $M$ of the closures lies in $X$ and in $L$, since
$L$ is the intersection of its open neighbourhoods in a Hausdorff space.
Thus $M$ is compact and contains $K$.

If $O$ is any open neighbourhood of $M$ in $Y$, the decreasing closed
sets $F_n=\overline{V_n}\setminus O$ have empty intersection.
Some $F_n$ misses $L$ by compactness, so $B_m$ misses $F_n$ for some $m$.
Then $V_{\max(n,m+1)}$ lies in $\overline{V_n}$ and misses $F_n$,
hence is contained in $O$. Since $M\subseteq V_j$ for every $j$,
the traces of the $V_j$ form the required countable outer base at $M$ in $X$. $\blacksquare$
