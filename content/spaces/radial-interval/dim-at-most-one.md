---
value: true
status: lean
lean: TopologyByExample.RadialInterval.dimAtMostOne
---
Use the [wedge of lines](results/wedge.md). Given a finite open cover,
choose one member containing the vertex and remove the vertex from
all the others. This leaves an open cover since the vertex is closed.

Pull the cover back to each line and shrink it there with multiplicity
at most two, keeping the original labels. On every line the origin
must belong to the one reserved label. Thus the shrunk sets agree at
the origins, so they descend to open sets in the quotient. They still
cover, and the multiplicity at the vertex is one. $\blacksquare$
