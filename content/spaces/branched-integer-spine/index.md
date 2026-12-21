---
name: Branched integer spine with one end
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.EndFan.Space
  module: TopologyByExample.Spaces.EndFanProfile
forms:
  subject: the branched integer spine with one end
---
## Definition

Take a tree with spine vertices $v_n$ for $n\in\mathbb Z$ and
an edge $e_n$ between $v_n$ and $v_{n+1}$. At each $v_n$ attach
countably many pendant vertices $w_{n,k}$, for $k\in\mathbb N$,
by edges $s_{n,k}$. Each vertex and each edge is a single point of
the space. Add one more point $\infty$.

Edges are isolated. The least open neighbourhood $N(x)$ of a vertex
$x$ consists of the vertex and all edges incident to it. At $\infty$
take as a neighbourhood base the tails
$$
T_m=\{\infty\}\cup\bigcup_{n\ge m}
\left(N(v_n)\cup\bigcup_k N(w_{n,k})\right),
\qquad m\in\mathbb Z.
$$
In particular $T_m$ contains the incoming edge $e_{m-1}$.
These neighbourhoods form a basis since a neighbourhood containing
a vertex contains all its incident edges, and the tails are nested.

## Description

The end has [no compact neighbourhood](weakly-locally-compact.md).
Yet the space is [contractible](contractible.md),
[locally connected](locally-connected.md) and
[of covering dimension at most one](dim-at-most-one.md).
Its [homeomorphism group](compact-open-homeo-group.md) is topological
in the compact-open topology and has
[finitely many orbits](finitely-many-orbits.md) on the space.
