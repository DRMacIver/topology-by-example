---
name: 'Disjoint rows separating the two cofinite capture conditions at one point'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-3, alpha-2, countable, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.AllRowsExample.exists_point
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space $X$
whose [countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
The unique nonisolated point $x$ satisfies the
[unrestricted full dichotomy](transversal-overlap.md) and
[$\alpha_3$](../properties/alpha-3.md) and
[fails $\alpha_2$](../properties/alpha-2.md).

There is a disjoint [converging array](alpha-triple-tails.md)
$(S_n)$ at $x$ witnessing [failure of cofinite capture on every row](transversal-all-rows.md)
in the following sense.

* For every choice of infinite $T_n\subseteq S_n$, some set
  converging to $x$ meets every $T_n$.
* No set $A$ converging to $x$ has $S_n\setminus A$ finite
  for every $n$.

## Proof

We use a matrix on $\mathbb N^2$ with its standard columns
$C_n=\{n\}\times\mathbb N$ as the disjoint array. An ultrafilter
on the column labels will determine exactly which collections of
columns can be captured by one converging set.

*Choice of ultrafilter and space.* Under $\mathfrak p=\mathfrak c$
there is a [free ultrafilter](../glossary/filter-and-ultrafilter.md)
$q$ on $\mathbb N$ which is a [$P$-point](../glossary/p-point.md).
For instance the [construction with three bounds](alpha-triple-construction.md)
supplies one on taking the first two ideals to consist of all
finite sets and the third to be $\mathcal P(\mathbb N)$. The
first ideal is proper and every infinite set belongs to the third.

Apply the [construction with sublinear column sizes](transversal-sublinear-matrix.md)
to $q$, and let $x=(0,0)$ be the corner. By the
[properties of the matrix construction](alpha-timing-matrix.md),
this gives a countable Hausdorff almost discrete Fréchet–Urysohn
space with strongly Fréchet–Urysohn countable power. The corner
is nonisolated since $C_0$ is infinite and converges to $x$.
All other points are isolated.

*The two positive properties.* Since $q$ is a $P$-point, the
[selection argument for sublinear column sizes](transversal-sublinear-unrestricted.md)
gives both the unrestricted full dichotomy and $\alpha_3$ at $x$.
It applies to arbitrary converging rows there.

*The disjoint array.* Set $S_n=C_n$. The construction provides
a converging set meeting every row of any prescribed thinning.
By the [computation of the row ideals](transversal-sublinear-ideals.md)
the collections of columns on which a single converging set can
have infinite intersections are precisely the $L\notin q$.
Since $\mathbb N\in q$, no converging set meets every $C_n$
infinitely. This rules out both $\alpha_2$ at $x$ and cofinite
capture of every row of this array. $\blacksquare$
