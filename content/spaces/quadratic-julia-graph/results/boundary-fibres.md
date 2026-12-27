---
name: 'Boundary fibres in intermediate graphs'
status: lean
lean: TopologyByExample.nowhereDense_boundaryFibres
order: 13
---
## Statement

Write $\mathcal K$ for the [graph of bounded orbits](../../filled-quadratic-julia-graph/index.md).
In every $G$ with $\mathcal J\subseteq G\subseteq\mathcal K$ the
points over $\partial M$ form a closed nowhere dense set.

## Proof

Closedness follows from continuity of the first projection.
The complement of $\partial M$ is dense in the plane because $M$
is closed. Its preimage in $\mathcal J$ is dense there by
[openness of projection](projection.md). Its closure in the ambient
space therefore contains $\overline{\mathcal J}$, including
[all bounded pairs over the boundary](../../quadratic-julia-graph-closure/results/fibres.md).
Every point of $G$ over $\partial M$ is thus approximated from within
$G$ by points over other parameters. $\blacksquare$
