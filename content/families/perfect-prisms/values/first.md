---
property: trivial-first-homology
value: true
status: lean
lean: TopologyByExample.CWPerfect.trivialFirst
lean_proof: "TopologyByExample.CWPerfect.trivialFirst odd torsion o hf"
---
We compute the positive integral homology of $B_2$ and $B_3$ using the
[two subcomplexes in each construction](asph.md). In both cases the
pieces and the intersection are nonempty and path connected, so the
degree-zero map in Mayer–Vietoris is the injection
$n\mapsto(n,-n)$.

*The common circle in $B_2$.* Both pieces retract to the
[acyclic Higman complex](../../../spaces/higman-four-block-complex/acyclic.md).
Exactness gives $H_1(B_2)=0$. In degrees $n\ge 2$ the boundary gives
an isomorphism $H_n(B_2)\cong H_{n-1}(|A|)$. Thus the only nonzero
positive group is $\mathbb Z$ in degree two.

*The common torus in $B_3$.* The retraction of $|Z|$ onto
$|H|\times |H|$ and the Künneth formula show that $|Z|$ is acyclic.
The same formula identifies the homology of each strip with that of
its circle by projection. In degree one the map from the common torus
to the direct sum of the two strip groups is therefore
$$
\mathbb Z^2\longrightarrow\mathbb Z^2,\qquad (m,n)\longmapsto(m,-n).
$$
It has zero kernel and cokernel. Since the strips have zero second
homology, exactness gives $H_1(B_3)=H_2(B_3)=0$. In degrees $n\ge3$
the boundary identifies $H_n(B_3)$ with $H_{n-1}(|A|\times |A|)$.
This leaves just $\mathbb Z$ in degree three.

*The product.* The [torus attachment calculation](../../torsion-prisms/values/homology.md)
gives $H_1(D)=0$. By the
[degree-one Hurewicz theorem](../../../properties/trivial-first-homology.md),
every homomorphism from either fundamental group to an abelian group
is trivial. A homomorphism from
$\pi_1(B_d)\times\pi_1(D)$ to an abelian group is trivial on both
coordinate subgroups, which generate the product. In particular the
abelianisation of the [product fundamental group](../../../theorems/product-abelian-fundamental-group.md)
is trivial. Applying Hurewicz again gives $H_1(B_d\times D)=0$.
The [deformation retraction](../index.md) transfers both cases to
the required spaces. $\blacksquare$
