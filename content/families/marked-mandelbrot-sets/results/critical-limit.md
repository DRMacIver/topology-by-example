---
name: 'Two Hausdorff limits at the critical mark'
status: lean
lean: TopologyByExample.continuousAt_markedCompacts_zero
order: 17
---
## Statement

As $z\to0$, in the Hausdorff metric on nonempty compact plane sets,
$$
 M_z\longrightarrow M,\qquad\partial M_z\longrightarrow\partial M.
$$

## Proof

*Upper bound for the sets.* The [projection to the starting point](../../../spaces/filled-quadratic-julia-graph/results/starting-point.md)
of the graph of bounded orbits is proper, hence closed. For an open
set $U\supseteq M$, the marks with some bounded parameter outside $U$
form a closed set missing zero. Thus $M_z\subseteq U$ for small $z$.

*Lower bound for the boundaries.* Every open set meeting $\partial M$
continues to meet $\partial M_z$ for small $z$, by
[lower semicontinuity](../../marked-mandelbrot-boundaries/results/moving.md).

*The interior.* For $c\in\operatorname{int}M$ the pair $(c,0)$ lies in
the interior of the [graph of bounded orbits](../../../spaces/filled-quadratic-julia-graph/results/interior.md),
by attraction of the critical orbit. Thus a whole neighbourhood
of $c$ lies inside $M_z$ for all small $z$. Together with the lower
bound for the boundaries this gives the lower bound for the sets.

Finally, any limit of boundary points along $z\to0$ belongs to $M$
by the upper bound and cannot be interior by the preceding argument.
All nearby marked sets lie in a common bounded disc by the
[second escape test](levels.md), so this gives the upper bound for the
boundaries. These two-sided neighbourhood conditions give Hausdorff
convergence. $\blacksquare$
