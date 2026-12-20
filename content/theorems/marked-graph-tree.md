---
name: The fixed-point property of a graph with every vertex marked
kind: general
concerns:
  properties: [fixed-point-property]
status: lean
lean: TopologyByExample.MarkedGraph.fixedPointProperty_iff_delete_loops
---
## Statement

Let $G$ be a nonempty finite multigraph without isolated vertices. Keep
the ordinary open sets missing all vertices or having countable
complement. The resulting space has the
[fixed-point property](../properties/fixed-point-property.md) exactly
when deleting all loops leaves a tree.

## Proof

By the [map criterion](marked-coarsening-maps.md) a self-map without
fixed points sends vertices to vertices. Indeed a vertex mapping
elsewhere gives a cocountable fibre closed in the ordinary graph.
Every nonempty ordinary open set contains a nondegenerate subarc, so
the map would be constant. Thus we can use the
[avoiding-walk criterion](marked-graph-extensions.md).

*Obstructions.* If the graph is disconnected, send one component to a
vertex of another and all remaining components to a vertex of the first.
If a nonloop edge with endpoints $a,b$ is not a bridge, then $a,b$ stay
joined after deletion of any one edge. Send $a$ to $b$ and all other
vertices to $a$. Both prescriptions move every vertex and satisfy
the required walk conditions.

*The tree case.* Loops can be omitted from walks. Suppose the remaining
graph is a tree and $f$ is a vertex map passing the criterion. From any
vertex $x$ take the first edge $d$ on the simple path to $f(x)$, and
write $y$ for its other end. The component $T$ of $y$ after deleting $d$
contains $f(x)$ and excludes $x$. The walk condition at $d$ puts $f(y)$
in $T$ as well.

We may therefore choose a smallest component $S$ obtained by deleting
some edge $e$ and containing both an endpoint $x$ of $e$ and $f(x)$.
Apply the previous construction again at $x$. The resulting $T$ meets
$S$ at $f(x)$, and no walk in $T$ can use $e$ since $x$ is absent.
Thus $T$ is a proper subset of $S$, a contradiction. $\blacksquare$
