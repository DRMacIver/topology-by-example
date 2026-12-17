---
name: Connectedness of graphs with Bernstein edges
kind: transfer
operator: bernstein-graph
conditions: [arg1.nonempty]
clauses:
  - [result.connected]
  - [result.locally-connected]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.connected
lean_proof: "⟨inferInstance, inferInstance⟩"
---
## Statement

The [graph with Bernstein edges](../operators/bernstein-graph.md) over every nonempty space is connected and locally connected.

## Proof

The two tails on each edge are connected since they are
intersections of $B$ with open half-planes. Each tail accumulates
at the corresponding endpoint because $B$ meets every vertical line.

Consider a tube over a nonempty open set $U$. The vertices in
$S\cap U$ and all edges between them form a connected set, since
each such edge together with its endpoints is connected. Each
remaining tail in the tube meets this set in its closure. The
resulting connected union is dense in the tube by density of
$S\cap U$ in $U$. Thus every tube is connected. The whole space
is a tube, and the open edges themselves are locally connected. $\blacksquare$
