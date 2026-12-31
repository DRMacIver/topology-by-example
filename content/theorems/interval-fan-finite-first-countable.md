---
name: First countability of an interval fan over a finite base
kind: transfer
operator: interval-fan
clauses:
  - [~arg1.finite, result.first-countable]
status: lean
lean: TopologyByExample.IntervalFan.first_of_finite
lean_proof: fun h ↦ TopologyByExample.IntervalFan.first_of_finite
---
## Statement

For every [finite](../properties/finite.md) space $X$, its
[interval fan](../operators/interval-fan.md) $F(X)$ is
[first countable](../properties/first-countable.md).

## Proof

Use the notation $e_x:[0,1]\to F(X)$ for the interval labelled by
$x$. At the apex, use final strips of rational length on all the
intervals at once. Every neighbourhood contains one such strip
together with the apex because there are only finitely many intervals.
At an interior point of any interval, take the usual countable base of
open subintervals avoiding both endpoints.

For a vertex $(x,0)$ use sets of the form
$$\{e_y(t):y\in V,\ 0\le t<r\},$$
where $V$ is an open neighbourhood of $x$ in $X$ and $0<r<1$ is
rational. These sets are open by the definition of the fan, and there
are only finitely many choices of $V$. Given an open neighbourhood of
$(x,0)$, take its trace for $V$ and choose $r$ small enough on all
intervals labelled by members of $V$. This gives a countable local
base even when $X$ is not discrete. $\blacksquare$
