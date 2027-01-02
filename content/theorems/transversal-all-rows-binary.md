---
name: 'Cofinite capture on every row in a binary product'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.AllRowsAt.prod
---
## Statement

If [cofinite capture on every row](transversal-all-rows.md) holds at
$x\in X$ and at $y\in Y$, then it holds at $(x,y)$ in the
[product](../operators/product.md) $X\times Y$.

## Proof

Take countably infinite rows $S_n$ converging to $(x,y)$ such that
every thinning admits a set converging to $(x,y)$ and meeting
every thinned row.

On $X\times Y$ consider the two topologies induced by the projections.
Both are coarser than the product topology, so the rows and the
sets chosen for the thinnings still converge in each. Cofinite
capture on every row [passes to both induced topologies](transversal-all-rows-inducing.md).

In the first topology obtain a set $A$ containing all but finitely
many points of every $S_n$ such that $A\setminus(U\times Y)$ is
finite for every neighbourhood $U$ of $x$. In the second obtain
a set $B$ containing all but finitely many points of every $S_n$
such that $B\setminus(X\times V)$ is finite for every neighbourhood
$V$ of $y$.

Now $S_n\setminus(A\cap B)$ is the union of two finite sets for
each $n$. Also
$$
 (A\cap B)\setminus(U\times V)
 \subseteq (A\setminus(U\times Y))\cup(B\setminus(X\times V)).
$$
Thus $A\cap B$ converges to $(x,y)$ in the product topology.
$\blacksquare$

For [nonempty products](transversal-all-rows-product.md) of spaces
with cofinite capture on every row, the
[bounding number](bounding-dominating-splitting-numbers.md)
determines how many non-indiscrete factors are allowed.
