---
name: 'Directed covers by $\alpha_3$ subspaces and the partial dichotomy in countable products'
kind: general
concerns:
  properties: [alpha-3, partial-transversal-dichotomy]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Transversal.partial_pi_of_three_cover
---
## Statement

Let $I$ be countable and $x\in X=\prod_{i\in I}X_i$.
A set *converges* to a point if each neighbourhood of the point
contains all but finitely many members of the set.

Suppose that for each $i\in I$ there is a family $\mathcal F_i$
of fewer than $\mathfrak b$ subspaces of $X_i$, where $\mathfrak b$
is the [bounding number](bounding-dominating-splitting-numbers.md),
with the following properties.

* Each member contains $x_i$ and has [$\alpha_3$](../properties/alpha-3.md).
* The family is *directed by inclusion*. For any two members
  some member contains their union.
* Every countable set converging to $x_i$ lies in some member.

Then the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
holds at $x$.

## Proof

Let $(S_n)$ be disjoint countably infinite sets converging to $x$.
Suppose every thinning has an infinite partial transversal converging
to $x$. We find infinite parts of infinitely many rows inside a
single product of $\alpha_3$ subspaces.

*Testing all finite restrictions.* Take as boxes the finite
intersections of cylinders $\pi_i^{-1}(K)$ with $K\in\mathcal F_i$,
including $X$ for the empty intersection. There are fewer than
$\mathfrak b$ cylinders by [regularity of $\mathfrak b$](bounding-number-regular.md)
and countability of $I$. The same bound holds for the boxes,
since the finite subsets of a set of size $\kappa$ number at
most $\max\{\aleph_0,\kappa\}$.

Enumerate each $S_n$ without repetitions as $(s_{n,j})_{j\in\mathbb N}$.
For each box $B$, if $S_n\cap B$ is finite let $f_B(n)$ bound the
indices $j$ of its points, using zero for an empty intersection.
Set $f_B(n)=0$ for an infinite intersection. Choose $g$ eventually
dominating every $f_B$ and keep
$$
 T_n=\{s_{n,j}\mid j>g(n)\}.
$$
Take an infinite partial transversal $A\to x$ of this thinning.
For any box $B$ containing $A$, infinitely many original rows meet
$B$ infinitely. Indeed, for every sufficiently large $n$ in the
domain of the transversal, $T_n$ meets $B$ and $g(n)\ge f_B(n)$.
A finite intersection $S_n\cap B$ would have been deleted.

*Choosing the subspaces.* Each projection $\pi_i[A]$ is countable
and converges to $x_i$ by continuity. Choose $K_i\in\mathcal F_i$
containing it. Fix an injection $e:I\to\mathbb N$. For each $m$
the box
$$
 B_m=\bigcap_{e(i)<m}\pi_i^{-1}(K_i)
$$
contains $A$. Choose successively distinct $n_m$ for which
$R_m=S_{n_m}\cap B_m$ is infinite.

At coordinate $i$ the rows $R_m$ with $m>e(i)$ project into $K_i$.
The union of the other rows is a finite union of countable sets
converging to $x$, hence countable and converging to $x$. Its
projection lies in some $L_i\in\mathcal F_i$. By directedness
choose $M_i\in\mathcal F_i$ containing $K_i\cup L_i$.

*Applying $\alpha_3$.* The point $x$ and every $R_m$ lie in
$\prod_i M_i$, whose product topology is the subspace topology.
The rows therefore converge to $x$ there. This product
[has $\alpha_3$](countable-products-alpha-2-3.md), so a set
converging to $x$ meets infinitely many $R_m$ in infinite sets.
It still converges in $X$ and has the same successes on the
distinct original rows $S_{n_m}$. $\blacksquare$
