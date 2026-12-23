---
name: Graph with pathless edges
arity: 1
lean: TopologyByExample.PathlessGraph.onDense {arg1}
notation: 'P_G({arg1})'
phrase: the graph with pathless edges over {arg1}
---
## Definition

Let $S\subseteq X$ be the dense set chosen for the [graph on a dense set](dense-graph.md) $G(X)$. Fix two distinct points $p,q$ of the
[sine continuum network](../spaces/sine-continuum-network/index.md) $E$.
For each ordered pair of distinct points $a,b$ of $S$, take countably
many copies of $E$, identifying $p$ with $a$ and $q$ with $b$ in each copy.

In the **graph with pathless edges**, the interior $E∖\{p,q\}$ of
each edge is open and carries its original topology. For open $U$ in
$X$ and open neighbourhoods $P,Q$ of $p,q$ in $E$, form a tube as follows.

* Include the vertices in $U$ and all edges joining two vertices of $U$.
* On edges leaving $U$ include the part in $P$ with the endpoints removed.
* On edges entering $U$ include the part in $Q$ with the endpoints removed.

These tubes with $x∈U$ form a neighbourhood base at the vertex $x$.
