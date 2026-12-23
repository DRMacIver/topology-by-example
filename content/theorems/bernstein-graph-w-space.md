---
name: Graphs with Bernstein edges and $W$-spaces
kind: transfer
operator: bernstein-graph
rule: iff-all
property: w-space
status: lean
lean: TopologyByExample.EdgeGraph.wSpace_iff
lean_proof: "(TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).wSpace_iff"
---
## Statement

The [graph with Bernstein edges](../operators/bernstein-graph.md) $G_B(X)$ is a [$W$-space](../properties/w-space.md) if and only if $X$ is.

## Proof

*If $X$ is a $W$-space.* The first player has a winning strategy at every point of $X$. So the first player has [a winning strategy at every point of the graph](winning-strategy-graphs.md).

*If $G_B(X)$ is a $W$-space.* The vertices form [a closed copy of $X$](bernstein-graph-separation.md) in the graph. At a vertex $x$, the first player wins in $X$ by intersecting the neighbourhoods of a winning strategy at $x$ in the graph with the set of vertices. $\blacksquare$
