---
name: 'A single array determining all rules for infinite intersections'
kind: general
concerns:
  properties: [alpha-3, alpha-4, countable, t2, almost-discrete, strongly-frechet-urysohn, frechet-urysohn]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.universal
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $I$ be any proper ideal on $\mathbb N$ containing all finite sets.
There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[$\alpha_4$](../properties/alpha-4.md) space with
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
[countable power](../operators/countable-power.md) whose nonisolated
point $x$ has the following properties.

* On one disjoint array of rows converging to $x$, the
  [row ideals](alpha-timing-projection.md) for cofinite and infinite
  intersection both equal $I$.
* On every converging array, the infinite-intersection ideal lies
  above $I$ in the [Katětov order](alpha-timing-katetov.md).

## Proof

*The model.* Use the [Fubini product](alpha-timing-infinite.md)
$\mathcal B=I\otimes\mathrm{Fin}$ as bounding ideal on
$D=\mathbb N\times\mathbb N$. It contains all standard fibres
$R_i=\{i\}\times\mathbb N$, and no member meets every fibre
infinitely. It admits $\alpha_4$ selections on arbitrary infinite
input rows. Choose distinct points, one per row. Either some fibre
contains infinitely many of them, in which case keep just those,
or the whole selection belongs to $\mathcal B$.

Apply the [matrix selection theorem](alpha-timing-matrix.md)
with no extra requirement. This gives the stated topological
properties, including $\alpha_4$. A converging set belongs to
$\mathcal B$, so on the standard array the infinite-intersection
ideal is contained in $I$.
For $H\in I$ the whole union of fibres indexed by $H$ belongs to
$\mathcal B$. We therefore have cofinite capture on $H$, proving
both equalities.

*The reduction.* Now let $s_n$ be an arbitrary array converging to $x$. Label its
points by their first coordinates. Use the
[thinning argument for pairs](alpha-timing-fubini-order.md) on
these rows. In each row with an infinite section keep one such
section and write $g(n)$ for its label. In all remaining rows keep
the points with label at least $n$, and put $g(n)=0$.

Whenever $g[H]\in I$, the union of the retained portions over
$H$ belongs to $\mathcal B$. Indeed any label $r\notin g[H]$
appears only finitely often, and only in rows $n\le r$.
The cofinite conclusion of the matrix selection theorem on the
retained subarray gives infinite intersection with every $s_n$
for $n\in H$. For finite $H$ one can simply join the rows.
In particular, taking $H=g^{-1}[B]$ for each $B\in I$ shows
that $g$ is the required reduction. $\blacksquare$

## Testing a rule on one array

To test an infinite-intersection rule at $x$ it suffices to test
the standard array with arbitrary repetitions. More precisely, let
$P$ be any family of index sets. Every array admits infinite
intersection on some $H\in P$ if and only if for every map
$f:\mathbb N\to\mathbb N$ some $H\in P$ has $f[H]\in I$.

*Necessity.* Repeat the standard rows according to $f$. Infinite
intersection on $H$ then puts $f[H]$ in their infinite-intersection
ideal, which is $I$.

*Sufficiency.* Apply the condition to the map $g$ obtained from
the given array. The preimage of $g[H]$ contains $H$ and belongs
to its infinite-intersection ideal. $\blacksquare$
