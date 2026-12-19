---
name: Sharp amalgam bouquet
arity: 1
lean: TopologyByExample.LiphamAmalgam.Over {arg1}
notation: 'A^{\sharp}({arg1})'
phrase: the sharp amalgam bouquet over {arg1}
---
## Definition

Let $Y$ be the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md)
with its countable closed discrete core $K$. Fix $p\in Y\setminus K$ and call
the points of $P=K\cup\{p\}$ the *ports*. The **sharp amalgam bouquet** over $X$ has underlying set
$$
X\sqcup K\sqcup\bigl(X\times(Y\setminus P)\bigr).
$$
For $x\in X$, the map $i_x:Y\to A^\sharp(X)$ sends $p$ to $x$, fixes $K$, and sends every
other $y$ to $(x,y)$. Thus copies of $Y$ share the points of $K$ and meet $X$ at their
respective copies of $p$.

Use the following basic neighbourhoods, with $U$ open in $Y$ and $V$ open in $X$.

- At $(x,y)$ use $\{x\}\times U$ for $y\in U\subseteq Y\setminus P$.
- At $x\in X$ use $V\cup(V\times(U\setminus P))$ for $x\in V$ and $U\cap P=\{p\}$.
- At $k\in K$ use $\{k\}\cup(X\times(U\setminus P))$ for $U\cap P=\{k\}$.

Every point has such a neighbourhood since $P$ is closed and discrete.
Intersections of two basic neighbourhoods at the same point are obtained by intersecting
the corresponding open sets. At every point of a basic neighbourhood one can take a
basic neighbourhood inside it, since $Y\setminus P$ is open.

## Notes

For nonempty totally disconnected $X$ this gives a
[Baire biconnected space without a dispersion point](../theorems/sharp-amalgam-bouquet-dispersion.md).
If $X$ fails to be locally metrizable, the
[bouquet fails to be homogeneous](../theorems/sharp-amalgam-bouquet-symmetry.md).
