---
name: Complete directed graph on the Fortissimo space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FortissimoGraph.Point
  module: TopologyByExample.Spaces.FortissimoGraph
forms:
  subject: the complete directed graph on the Fortissimo space
---
## Definition

Take as vertices the [Fortissimo space](../fortissimo-aleph-one/index.md)
$F=\omega_1\cup\{p\}$. For each ordered pair $x,y\in F$ adjoin one
point $[x,y]$, called an edge. In particular there is a loop $[x,x]$
at each vertex $x$.

A set is open if its trace on the vertices is open in $F$ and it
contains every edge incident to a vertex in the trace. For $V\subseteq F$
write $S(V)$ for $V$ together with all edges incident to $V$.
The open sets $S(V)$ for $V$ open in $F$, together with the edge
singletons, form a base.

## Description

The graph is [locally path connected](locally-path-connected.md),
[semiregular](semiregular.md) and [well-based](well-based.md).
It is [quasi-sober](quasi-sober.md) and [$T_0$](t0.md).
The vertices form a closed copy of $F$ that prevents
[compact generation](k2-space.md).
