---
value: false
status: lean
lean: TopologyByExample.HigmanRealization.nonabelian
---
Build a breadth-first tree of the comparability graph starting at $56$,
visiting neighbours in increasing order. In the edge presentation label
tree edges by $1$ and put
$$
(g_{45,83},g_{46,83},g_{11,83},g_{18,83})=(x_0,x_1,x_2^{-1},x_3).
$$
Scan the chains $i<j<k$ in lexicographic order. Whenever exactly two edge
labels are known, use $g_{ij}g_{jk}=g_{ik}$ to assign the third immediately.
This eliminates one generator and one relator. Starting with $87$ labelled
edges, the totals after successive scans are $283,386,433,452,466,485,504,514,515$.
After free and cyclic reduction, the only nonempty relators come from
$(0,25,75),(17,29,76),(17,34,77),(17,42,81)$. They give the
[displayed relations](index.md) for $i=3,2,1,0$ respectively.

To see that the generators do not
commute, first form the amalgam on $x_0,x_1,x_2$ of the two consecutive
Baumslag–Solitar groups over $\langle x_1\rangle$. The outside generators
generate a free group by the normal form theorem, since no nonzero power
of either belongs to the common cyclic subgroup. This follows from the
affine action of $\langle u,v\mid vuv^{-1}=u^2\rangle$ in which $u$ translates
by one and $v$ doubles. Repeat for $x_2,x_3,x_0$ and amalgamate the two
groups along the free subgroup on $x_0,x_2$. The first Baumslag–Solitar
group embeds in the result and its generators do not commute. $\blacksquare$
