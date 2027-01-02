---
name: The full transversal dichotomy is hereditary
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.FullTransversalDichotomy.of_embedding
---
## Statement

If $Y$ embeds in a space $X$ satisfying the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md),
then $Y$ satisfies it too.

## Proof

Identify $Y$ with its image in $X$. A subset of $Y$ converges to
$y\in Y$ in $Y$ exactly when it does in $X$, since neighbourhoods in
$Y$ are traces of neighbourhoods in $X$.

Take pairwise disjoint countably infinite rows in $Y$ converging to
$y$. Suppose every thinning has a full transversal converging to $y$.
The same transversals work in $X$. Thus some set in $X$ converges to
$y$ and contains all but finitely many points of each of infinitely
many rows. Intersecting this set with $Y$ preserves both convergence
and all the row intersections. $\blacksquare$
