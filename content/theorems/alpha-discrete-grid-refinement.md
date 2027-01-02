---
name: 'Every injective grid in a Hausdorff space has a discrete refinement'
kind: general
concerns:
  properties: [t2]
status: lean
lean: TopologyByExample.Alpha.Control.Fans.discrete_subgrid
---
## Statement

Let $t:\mathbb N^2\to X$ be injective, where $X$ is
[Hausdorff](../properties/t2.md). Fix $x\in X$. There are injections
$r:\mathbb N\to\mathbb N$ and $c_i:\mathbb N\to\mathbb N$ for
$i\in\mathbb N$ such that
$$
 \{t(r(i),c_i(j)):i,j\in\mathbb N\}
$$
is a discrete subspace of $X$ missing $x$.

## Proof

We keep infinitely many rows and arrange that, near each retained
point, only finitely many rows occur. A second choice makes each of
those rows meet a neighbourhood of the point finitely.

*Possible limits of rows.* Fix a free
[ultrafilter](../glossary/filter-and-ultrafilter.md) $p$ on $\mathbb N$.
Let $p_i$ be its image along $j\mapsto t(i,j)$. Each $p_i$ has at
most one limit by Hausdorffness. Let $y_i$ be this limit when it
exists, and $x$ otherwise.

Keep infinitely many rows so that each retained row contains only
finitely many of the retained $y_i$. If some row $k$ contains $y_i$
for infinitely many $i$, take those $i$ other than $k$. All the
retained $y_i$ then lie in the discarded row $k$, which is disjoint
from every retained row. Otherwise keep all rows. Renumber the
retained rows by $\mathbb N$.

*An ultrafilter on the grid.* Define an ultrafilter $q$ on $X$ by
$$
 A\in q\quad\Longleftrightarrow\quad \{i:A\in p_i\}\in p.
$$
The filter laws follow by taking finite intersections, and the
ultrafilter law by taking complements. Let $S$ consist of all points
of the retained rows except $x$, the $y_i$, and the limit of $q$ if
it exists. Each row has lost only finitely many points, so $S\in p_i$
for every $i$. No point of $S$ is a limit of any $p_i$ or of $q$.

*Thinning the rows.* Whenever an ultrafilter $a$ has no limit in $S$,
there are $V_n\in a$ such that each $z\in S$ has a neighbourhood
disjoint from all sufficiently late $V_n$. Indeed, for each $z$
choose a neighbourhood whose complement belongs to $a$. List the
complements in order of an enumeration of the countably infinite
set $S$, allowing repeated complements. Take successive finite
intersections.

Use this construction for $q$ to obtain $V_n$ and for $p_i$ to obtain
$W_{i,j}$, indexed by $j$. Choose distinct $i(n)$ with
$V_n\in p_{i(n)}$. This is possible since each set of eligible indices
belongs to $p$ and hence is infinite. In row $i(n)$ choose distinct
points indexed by $j$ from
$$
 S\cap V_n\cap W_{i(n),j}.
$$
These intersections belong to $p_{i(n)}$, so again there are
infinitely many choices at each step.

At each chosen point, a neighbourhood misses all sufficiently late
$V_n$. For each of the remaining finitely many rows, a neighbourhood
misses all sufficiently late $W_{i(n),j}$. Their intersection meets the
chosen grid only finitely. Delete the other finitely many points using
[$T_1$](../properties/t1.md). This isolates the given point in the
chosen grid. $\blacksquare$
