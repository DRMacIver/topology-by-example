---
value: false
status: lean
lean: TopologyByExample.HigmanRealization.asph
---
The universal cover has nonzero second homology. To detect it, use the
[edge labels](abelian-fundamental-group.md). Among the 437 chains
$a<b<c<d$, the initial label $g_{ab}$ is the identity in 425 cases.
The other twelve begin with $(20,49)$ or $(24,50)$, both labelled
$t=x_3^{-1}$, of infinite order.

The opposite pairs $(20,24),(55,60),(62,80)$ span an octahedral sphere.
For each triangle introduce a variable $u_{abc}$ over $\mathbb F_3$.
For each tetrahedron impose
$$
\epsilon_{ab}u_{bcd}-u_{acd}+u_{abd}-u_{abc}=0,
$$
where $\epsilon_{ab}$ is $-1$ on the two exceptional initial edges and
$1$ otherwise. Prescribe zero on the octahedral faces except for
$u_{24,60,80}=1$. To check consistency, order the columns by triples
in lexicographic order and use elimination modulo three. The tetrahedron
matrix has rank $348$. Appending the eight coordinate rows gives rank
$356$, so any eight values are possible.

Lift the sphere to the universal cover. Starting with $q=1$ at its vertex
over $55$, label the vertices of the cover by group elements, requiring
$q(\tilde b)=q(\tilde a)g_{ab}$ along lifted edges. The triangle relations
and simple connectivity make the labels independent of the path. Put
$w(t^n)=(-1)^n$ and let $w$ be zero off $\langle t\rangle$.
Then $w(gt)=-w(g)$ everywhere. Assign a lifted triangle the value
$w(q(\tilde a))u_{abc}$. Its coboundary vanishes by the displayed
equations. All edge labels on the octahedron are trivial, so the
cocycle evaluates to $\pm1$ on the lifted fundamental cycle. That
integral cycle cannot bound. An aspherical complex would have contractible
universal cover. $\blacksquare$
