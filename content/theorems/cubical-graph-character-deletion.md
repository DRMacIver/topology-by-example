---
name: Removing vertices in a sign character of cubical homology
kind: general
concerns:
  properties: [cw-complex, rationally-acyclic]
status: lean
lean: TopologyByExample.CubeManifold.equiv_of_reduce
---
## Statement

Let $Z_\Gamma$ be the [cubical space of a finite graph](cubical-graph-cw.md)
with vertex set $V$. For $S\subseteq V$ let $H_n^S$ be the subspace
of $H_n(Z_\Gamma;\mathbb Q)$ on which changing sign in coordinate
$v$ acts as $-1$ for $v\in S$ and as $1$ otherwise.

Either of the following deletions preserves $H_n^S$ up to isomorphism,
restricting $S$ and the graph to the vertices left. They may be
repeated in any order in which the stated conditions hold.

* Delete a vertex outside $S$.
* Delete $v\in S$ if there is another $w\in S$ such that the closed
  neighbourhood of $v$ is contained in that of $w$.

## Proof

Order the vertices and use the product orientation on the cubes.
On each interval write $a=([1]+[-1])/2$ and $b=([1]-[-1])/2$
for zero-chains, and $e$ for half the oriented interval. Reflection
fixes $a$, negates $b,e$, and $\partial e=b$.

The cellular chains of $Z_\Gamma$ have a basis of tensor products
of these three chains in which the positions occupied by $e$ form
a clique. The simultaneous sign eigenspaces are subcomplexes and
give a direct sum decomposition. The summand for $S$ has $a$
outside $S$ and either $b$ or $e$ inside it. Its degree-$n$ basis
thus corresponds to cliques of size $n$ in the induced graph on
$S$. The differential deletes one vertex with alternating signs.
These are the augmented simplicial chains of the clique complex
on $S$, with degrees raised by one, including the empty clique
in degree zero.

This description is independent of all vertices outside $S$.
In the second case send $v$ to $w$ and fix the other vertices.
Every clique containing $v$ remains a clique upon adding $w$.
Thus this simplicial retraction followed by inclusion is homotopic
to the identity by the straight-line homotopy within each such
enlarged simplex. It induces an isomorphism on the indicated homology.
$\blacksquare$
