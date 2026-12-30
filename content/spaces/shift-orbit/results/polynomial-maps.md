---
name: 'A polynomial map continuous at one point is constant or a translation'
order: 3
status: lean
lean: TopologyByExample.ShiftOrbit.polynomial_maps
---
## Statement

Let $P\in\mathbb Z[t]$. For every point $z$ of $X$, the map
$n\mapsto P(n)$ of $X$ to itself is continuous at $z$ if and only if it is
constant or a translation. In all other cases its graph is dense in $X^2$.

## Proof

Constants and translations are continuous. Otherwise
$Q=P-P(0)$ is a nonzero polynomial different from $t$.
Both $t$ and $Q$ belong to $\mathcal P$. Projecting the
[dense tuple](polynomial-tuples.md) onto these two coordinates
and translating the second coordinate by $P(0)$ gives a dense
subset of the graph.

If $f$ were continuous at $x$, take disjoint open sets about
$f(x)$ and some different value. A neighbourhood of $x$
would map into the first open set, so the graph would miss
an open rectangle with second factor the other open set. $\blacksquare$
