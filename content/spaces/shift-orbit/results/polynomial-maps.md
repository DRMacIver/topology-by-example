---
name: 'Polynomial maps continuous at one point'
order: 3
status: lean
lean: TopologyByExample.ShiftOrbit.polynomial_continuousAt_iff
---
## Statement

A map $x\mapsto P(x)$ with $P\in\mathbb Z[t]$ is continuous at
one point of $X$ if and only if it is constant or a translation.
In all other cases its graph is dense in $X^2$.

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
