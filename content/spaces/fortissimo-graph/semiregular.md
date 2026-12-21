---
value: true
status: lean
lean: TopologyByExample.FortissimoGraph.semiregular
---
## Proof

An edge missing from an open star $S(V)$ also misses its closure,
since the edge is isolated. For a vertex $x$ outside $V$ the loop
$[x,x]$ is such an edge, and it belongs to every neighbourhood of $x$.
Thus $x$ is outside the interior of the closure. Each open star is
therefore regular open.

The same argument applies to an edge singleton. Each vertex is incident
to at least two edges, so every neighbourhood of the vertex contains
an edge distinct from the given one. Hence the edge singletons are regular
open too. $\blacksquare$
