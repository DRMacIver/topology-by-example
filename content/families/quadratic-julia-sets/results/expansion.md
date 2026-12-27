---
name: 'Exactly where the iterates expand'
status: lean
lean: TopologyByExample.isExpandingQuadratic_iff_notMem_frontier
order: 40
---
## Statement

There is a $p\ge1$ such that $|(f_c^p)'(z)|>1$ for every $z\in J_c$
if and only if $c\notin\partial M$.

## Proof

*Off the boundary.* The critical point either escapes or tends to an
[attracting cycle](../../../spaces/mandelbrot-interior/results/critical-limit.md),
by the [description of the interior](../../../spaces/mandelbrot-interior/results/attraction.md). The closure in
the plane of its orbit misses $J_c$. The expansion criterion for
hyperbolic polynomials gives the stated iterate.

*Expansion excludes the boundary.* Suppose there is such an iterate.
It has nonzero derivative at every Julia point, so $0\notin J_c$.
If $c\in M$, then $0\in\operatorname{int}K_c$. As in the
[critical orbit criterion](../../../spaces/mandelbrot-boundary/results/critical-closure.md),
expansion gives a compact trapping neighbourhood in the bounded Fatou
set for this orbit under the iterate. Trapping persists for nearby
parameters, so $c\in\operatorname{int}M$. If $c\notin M$, closedness of
$M$ suffices. $\blacksquare$
