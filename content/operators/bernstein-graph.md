---
name: Graph with Bernstein edges
arity: 1
lean: TopologyByExample.DenseBernsteinGraph.onDense {arg1}
notation: 'G_B({arg1})'
phrase: the graph with Bernstein edges over {arg1}
---
## Definition

Choose a countable dense set $S$ in $X$ if $X$ is separable and put
$S=X$ otherwise. Start with the [graph on this dense set](dense-graph.md).
For each ordered pair of distinct points of $S$ there are countably many
edges. Replace the interior of each edge by an open copy of
[Bernstein’s connected set](../spaces/bernstein-connected-set/index.md)
$B\subseteq\mathbb R^2$ with its subspace topology.

For open $U\subseteq X$ and $r>0$, the **tube** over $U$ contains
all vertices in $U$ and all edges with both endpoints in $U$.
For an edge with just its initial vertex in $U$ include the points
$(t,s)$ with $t<-r$. For one with just its terminal vertex in $U$
include those with $t>r$. Include no points of any other edge.
Tubes over neighbourhoods of $x$ give a neighbourhood base at $x$.
Equivalently, pull back the tubes of the original graph by projecting
each edge to its horizontal coordinate.
