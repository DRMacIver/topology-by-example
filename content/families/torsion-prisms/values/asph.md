---
property: aspherical
value: true
when: [single]
status: lean
lean: TopologyByExample.TorsionPrisms.asph
lean_proof: "(TopologyByExample.TorsionPrisms.asph m o).mpr h_single"
---
We show that the three [double cylinders](../index.md) used to form
$K$ and $D$ glue aspherical complexes by maps injective on fundamental
groups.

*The pieces.* The [four-block complex](../../../spaces/higman-four-block-complex/aspherical.md)
is aspherical. The circles and tori have Euclidean universal covers.
The Klein bottle is covered by the torus, so its universal cover is
also a plane. All products used in the first torus gluing are
[aspherical](../../../theorems/product-aspherical.md).

*The maps.* The loop on $i(A)$ represents, up to orientation and
basepoint, the [infinite-order generator $x_1$](../../../spaces/higman-four-block-complex/abelian-fundamental-group.md).
Thus $i$ induces an injection. The section $s$ has a left inverse, so
it too induces an injection. The covering $p$ acts by multiplication
by two on the circle group $\pi_1(S^1)$. The two maps out of $C\times A$
therefore induce injections on the products of fundamental groups.
Finally $t$ has a left inverse on $U$. Use $p$ of the first coordinate
on $C\times H$ and $C\times A$, and the first coordinate on $A\times A$.
These maps agree across both attachments, so together they preserve
the order.

*The universal covers.* At each gluing, van Kampen gives an amalgamated
free product. Normal form embeds each factor and gives a tree with
vertices the cosets of the two factors and edges the cosets of the
common subgroup. Indeed a path without backtracking represents a
reduced word, so cannot close. Over this tree the universal cover of
the ordinary double mapping cylinder consists of copies of the universal
covers of the targets joined by cylinders on the universal cover of the
source. The pieces over each vertex and edge are contractible. Over a
finite subtree the union is contractible by successively removing leaves,
gluing along contractible cylinder cross sections. A sphere map has
compact image in a finite subcomplex, hence lies over a finite subtree.
Thus higher homotopy vanishes at each step, first for $K$ and $|U|$,
then for $D$. The [deformation retraction](../index.md) gives the
conclusion for the prisms and their attachments. $\blacksquare$
