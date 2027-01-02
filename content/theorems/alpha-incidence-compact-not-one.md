---
name: 'Selection on all compact incidences can hold without $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Overlap.upper_separation
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a countable [Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md) space with
[$\alpha_{1.5}$](../properties/alpha-1-5.md) and without
[$\alpha_1$](../properties/alpha-1.md), whose
[countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
At every point [cofinite selection holds for all arrays with compact
incidence](alpha-incidence-all-countable.md).

## Proof

*Choosing an ultrafilter.* By
[$\mathfrak p=\mathfrak t$](pseudo-intersection-number-eq-tower-number.md)
the tower number equals the continuum. Choose a free ultrafilter
$u$ on $\mathbb N$ with the
[singleton selection property](tower-number-ultrafilter-selections.md).
It is a [P-point](alpha-incidence-p-points.md). Indeed, given
$A_n\in u$, select $a_n\in\bigcap_{j\le n}A_j$ with the range of
the sequence in $u$. This range is almost contained in each $A_j$.

A [compact-incidence array](alpha-incidence-compact-rank.md)
is point-finite, by applying the definition to principal ultrafilters.
Thus $u$ [allows thinning](alpha-incidence-thin-sums.md).
Its image $v_i$ under $n\mapsto(i,n)$ also allows thinning.
Pull the rows back by the map. Compact incidence is preserved
since each ultrafilter on the domain has an image ultrafilter on
the codomain.

*The square.* The [sum](alpha-incidence-thin-sums.md) $v=\sum_u v_i$
on $\mathbb N^2$ allows thinning. It contains no standard row,
since that row belongs to just one $v_i$ and $u$ is free. It
contains every set cofinite on each row, since such a set belongs
to every $v_i$.

For any compact-incidence array $(S_n)$, only finitely many rows
belong to $v$. Thin the remaining indices to an infinite set $J$
with $\bigcup_{n\in J}S_n\notin v$. Pairwise disjoint arrays
have compact incidence, as an ultrafilter contains at most one
of their rows. Apply the
[matrix theorem](alpha-incidence-matrix.md) with $v$ and the
class of all compact-incidence arrays. $\blacksquare$
