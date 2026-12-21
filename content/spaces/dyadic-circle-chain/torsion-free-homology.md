---
value: true
status: lean
lean: TopologyByExample.Zigzag.torsionFree
---
In the [two successive open covers](simply-connected.md)
both members are contractible and the intersection is the
preceding path-connected chain. Mayer–Vietoris shifts reduced
homology up one degree each time.

For the original chain of circles, send both $v_i(z)$ and $e_i(z)$
to $z$ at level $i$ of the [circle tower](../circle-tower/index.md).
This is continuous by the defining condition on open traces.
It induces a surjection on homology since
[each tower class comes from one circle](../circle-tower/torsion-free-homology.md).

Every cycle in the chain meets just a bounded interval of indices,
by compactness and the open cover by vertices with their incident
edges. In such an interval, move the lowest vertex onto its outgoing
edge by the identity and then collapse that edge onto the next vertex
by squaring. The maps are continuous by incidence, and the intermediate
map specialises pointwise to the initial and final maps, giving a
homotopy. Repetition carries the class to any sufficiently late
vertex circle. If it dies in the tower, a bounding chain lies below
some later level. Retracting to that level by iterated squaring
shows that the same class already dies after these moves in the chain.
Thus the comparison is an isomorphism.

The [tower has torsion-free homology](../circle-tower/torsion-free-homology.md),
so the two shifts give torsion-free positive homology. Degree zero
is infinite cyclic by path connectedness. $\blacksquare$
