---
value: true
status: lean
lean: TopologyByExample.FaceDisc.fixedPoint
---
Suppose a continuous self-map $f$ has no fixed point. It is monotone,
so no face $s$ is contained in $f(s)$, since iteration would then give
an ascending sequence that eventually stabilizes. For each vertex $a$
choose $g(a)\in f(\{a\})$. Then $g(s)\subseteq f(s)$ on each face.
Thus $g$ is a simplicial map carrying no nonempty simplex onto itself.

Work with rational simplicial chains on the [complex](index.md).
The boundary map on triangles is injective. In a relation among the
triangle boundaries, the coefficient at a triangle incident to an edge
of $B$ vanishes, and this propagates across interior edges throughout
the disc. The dimension of the cycle space of the connected graph is
$42-15+1=28$. The 27 independent triangle boundaries therefore leave a
one-dimensional first homology group. The
[edge differences](results/fundamental-group.md) vanish on triangle
boundaries and have periods $1$ and $2$ on $A$ and $B$ respectively,
so $[A]$ generates and $[B]=2[A]$.

The chain maps induced by $g$ have trace zero in every degree, since
each basis simplex maps to zero or to a different simplex up to sign.
The alternating sum of traces equals the alternating sum on homology.
Indeed, trace is additive on passing to an invariant subspace and its
quotient. Apply this first to cycles in chains and then to boundaries
in cycles, so the boundary contributions cancel. The trace on degree
zero homology is one by connectedness and degree two homology vanishes.
Consequently the trace on first homology is one, so $g$ preserves both
periods.

A closed walk of length at most three has period zero unless it runs
around an unfilled triangle. The only such triangles are $A$ and $B$.
A triangle through $z$ uses consecutive ring vertices. Two consecutive
ring vertices have only one common boundary neighbour, and a ring
vertex has just two boundary neighbours, so every triangle meeting the
ring is filled. The four orientations of the two remaining circuits have
distinct periods $1,-1,2,-2$. Hence $g$ takes each circuit onto itself.
It fixes their only common vertex $0$, a contradiction. $\blacksquare$
