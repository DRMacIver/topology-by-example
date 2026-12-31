---
name: A nonzero trace on the first surface
order: 9
status: lean
lean: TopologyByExample.TriangleGroups.Marked.first_trace
---
## Statement

Let $\alpha$ be an automorphism of $H$ preserving $\lambda$.
There is an $\alpha$-equivariant chain map $F$ on the first
triangle complex, acting by a permutation on vertices, with
nonzero alternating trace $s_K(F)$ on chains of $K$-orbits,
where $K=\ker(\lambda|_H)$.

## Proof

Use the [chain map fixing the marked vertex modulo $K$](chain-map.md).
On $K$-orbits it commutes with $G=H/K=A_{17}$, since $\alpha$
preserves the label map. Therefore each diagonal entry in the
orbit basis is constant on any one $G$-orbit.

Write $N=|G|$. A cell with stabiliser of order $d$ in $H$
contributes $N/d$ distinct $K$-orbits from its $H$-orbit.
Indeed $K$ acts freely, since each vertex rotation has its
full order on the seventeen labels. Thus the stabiliser of
the $K$-orbit in $G$ is the image of the original stabiliser
and has order $d$.

The edges and chambers are free for $H$, and so are all
vertices except for the two orbits with stabiliser orders
$2$ and $55$. On the latter orbit the diagonal entry is $1$,
since the map fixes the $K$-orbit of its representative $v$.
All other contributions are integral multiples of $N/2$.
Consequently
$$
 110\,s_K(F)=N(2+55m)
$$
for some integer $m$, which excludes zero. $\blacksquare$
