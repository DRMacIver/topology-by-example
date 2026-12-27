---
name: 'Upper semicontinuity of the marked sets'
status: lean
lean: TopologyByExample.isOpen_setOf_markedMandelbrotSet_subset
order: 22
---
## Statement

For open $U\subseteq\mathbb C$ the set of $z$ with $M_z\subseteq U$ is open.

## Proof

The complementary condition is that $(c,z)$ belongs to the closed
[filled Julia graph](../../../spaces/filled-quadratic-julia-graph/index.md)
for some $c\notin U$. Intersecting the graph with
$(\mathbb C\setminus U)\times\mathbb C$ gives a relatively closed set,
whose image under the [proper projection](../../../spaces/filled-quadratic-julia-graph/results/starting-point.md)
to $z$ is closed. $\blacksquare$
