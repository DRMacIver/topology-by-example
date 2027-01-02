---
name: 'Testing the transversal dichotomies in a subspace at one point'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.transversalAt_iff_of_embedding
---
## Statement

A set *converges* to a point if each neighbourhood of the point
contains all but finitely many members of the set.

Let $f:X\to Y$ be an embedding and $x\in X$. Suppose every set
converging to $f(x)$ has only finitely many points outside $f[X]$.
Then the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $f(x)$ in $Y$ if and only if it holds at $x$ in $X$. The same
equivalence holds for the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Identify $X$ with its image. A subset of $X$ converges to $x$ in
$X$ exactly when it does in $Y$, since neighbourhoods in $X$ are
traces of neighbourhoods in $Y$.

*From $X$ to $Y$.* Let $S_n$ be pairwise disjoint countably infinite
sets in $Y$ converging to $x$. Replace each row $S_n$ by
$R_n=S_n\cap X$. By hypothesis this removes only finitely many points
from each row, so the $R_n$ are still countably infinite. They converge
to $x$ in $X$.

If some thinning of the $S_n$ has no converging transversal of the
required kind, we are done. Otherwise every thinning of the $R_n$,
being a thinning of the $S_n$, admits such a transversal. All its
points lie in $X$, so it converges there too.

In the full case the dichotomy in $X$ gives a set $A$ converging to
$x$ with $R_n\setminus A$ finite for infinitely many $n$. For these
indices $S_n\setminus A$ is finite too. In the partial case the set
given by the dichotomy meets infinitely many $R_n$ in infinite sets,
so it meets the corresponding $S_n$ in infinite sets as well.

*From $Y$ to $X$.* The proofs of heredity for the
[full](subspace-full-transversal.md) and
[partial](subspace-partial-transversal.md) dichotomies work at the
specified point. Use the same rows and transversals in $Y$ and
intersect the resulting converging set with $X$. This preserves
its intersections with all the rows. $\blacksquare$

In particular either dichotomy at a point can be tested in any
neighbourhood of that point. The neighbourhood contains all but
finitely many points of every set converging to the point.
