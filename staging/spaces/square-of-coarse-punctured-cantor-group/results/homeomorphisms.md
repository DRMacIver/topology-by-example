---
name: The homeomorphisms
order: 1
status: lean
lean: TopologyByExample.TamePieces.cases_homeo
---
## Statement

For every homeomorphism $h$ of $W\times W$ there are homeomorphisms $\varphi$ and $\psi$ of $W$ such that either
$h(x,y)=(\varphi(x),\psi(y))$ for all $x,y$, or $h(x,y)=(\psi(y),\varphi(x))$ for all $x,y$.

## Proof

Call a set irreducible if any two nonempty relatively open subsets of it meet. The image of an irreducible set under a
continuous map and the closure of an irreducible set are irreducible.

*Closed irreducible subsets of $W$.* Such a set $E$ has at most one point or is equal to $W$. Suppose that
$E\ne W$ and that $E$ contains two points $a,b$. Choose a cylinder $N$ of $C$ with $a\in N$ and $b\notin N$. The sets
$E\cap N$ and $E\setminus N$ are closed subsets of the tame set $E$ in the subspace topology, and so they are closed in $W$. Hence
$E$ is the union of two disjoint nonempty closed sets, and it is not irreducible.

*Closed irreducible subsets of $W\times W$.* Let $Z$ be such a set with at least two points. We show that $Z$ is a row, a column or
$W\times W$. Let $Z_1$ and $Z_2$ be the closures of the two projections of $Z$. We claim that
$Z=Z_1\times Z_2$. Let $(x,y)\in Z_1\times Z_2$ and suppose $(x,y)\notin Z$. There are open sets
$U\ni x$ and $V\ni y$ with $(U\times V)\cap Z=\varnothing$. The sets $Z\cap(U\times W)$ and $Z\cap(W\times V)$ are
nonempty and relatively open in $Z$, and they are disjoint. This contradicts irreducibility. By the first step each
of $Z_1$ and $Z_2$ is a point or $W$, and they are not both points.

*Rows and columns.* [The space $W$ is hyperconnected](../../coarse-punctured-cantor-group/hyperconnected.md), so rows and columns are
closed irreducible sets. They have more than one point and are different from $W\times W$. Hence $h$ maps each row and each column
to a row or a column, and so does $h^{-1}$.

Suppose first that $h$ maps some row $R$ to a row. Two different rows are disjoint, whereas a row and a column
always meet. Hence no row is mapped to a column, since its image would meet $h(R)$. No column is mapped to a
row, since a column meets every row in exactly one point, while two rows are disjoint or equal. So
the second coordinate of $h(x,y)$ depends only on $y$ and the first only on $x$, and
$h(x,y)=(\varphi(x),\psi(y))$. The same is true for $h^{-1}$, which maps $h(R)$ to the row $R$. Hence $\varphi$ and $\psi$ are bijections, and they
and their inverses are continuous, being obtained by fixing one coordinate.

If $h$ maps no row to a row, it maps some row to a column. Apply the first case to $h$ followed by the exchange of
coordinates. $\blacksquare$
