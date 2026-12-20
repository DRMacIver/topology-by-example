---
property: torsion-free-homology
value: true
when: [core]
status: lean
lean: TopologyByExample.CWSquarePrisms.homology
lean_proof: "(TopologyByExample.CWSquarePrisms.homology a o).mpr h_core"
---
We compute the integral homology of $Q$. In each
[double cylinder](../index.md) the Mayer–Vietoris map from the source
to the sum of the two targets is the first induced map paired with the
negative of the second.

*The axes.* The [homology of $B_2$](../../perfect-prisms/values/first.md)
is that of a two-sphere. By the [product triangulation](../../torsion-prisms/index.md)
and Künneth formula, $|B\times B|$ has positive homology only in
degrees two and four. The two axes give a basis in degree two, and the
cross product of the generators gives a basis in degree four.

For $|T|$ the degree-two Mayer–Vietoris map is
$$
\mathbb Z^2\longrightarrow\mathbb Z^3,\qquad
(m,n)\longmapsto(m,n,-m-n).
$$
It is injective with cokernel $\mathbb Z$, in which both axes and the
second target represent the same generator. Thus $H_3(|T|)=0$ and
$H_2(|T|)=\mathbb Z$. Inclusion of the product induces an isomorphism
in degree four since the source has zero homology in degrees three
and four and the second target has zero fourth homology. All higher
groups vanish.

*The circle.* The targets have zero first homology, so $H_1(|T|)$
is the kernel of $(m,n)\mapsto(m+n,-m-n)$ in degree zero. This kernel
is infinite cyclic. The [left inverse of $\sigma$](../index.md) makes
$|\sigma|_*$ a split injection on first homology, hence an isomorphism
between the two infinite cyclic groups.

*The final gluing.* The [Higman complex is acyclic](../../../spaces/higman-four-block-complex/acyclic.md).
In degree one the Mayer–Vietoris map for $Q$ is therefore the isomorphism
just found. In degree zero it is the injection $m\mapsto(m,-m)$.
The circle has no higher homology. Hence $H_1(Q)=0$ and the inclusion
of $|T|$ induces isomorphisms in all degrees at least two. The only
nonzero groups of $Q$ are $\mathbb Z$ in degrees zero, two and four.
The [deformation retraction](../index.md) gives the same groups for
both spaces over $Q$. $\blacksquare$
