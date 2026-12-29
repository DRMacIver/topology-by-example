---
value: true
status: lean
lean: TopologyByExample.CWOctagon.Octagon.aspherical
---
We use the two open sets of a double mapping cylinder obtained
by deleting one end and then the other. They retract by
[deformation](../../glossary/homotopy-and-retract.md) onto their
respective ends, and the overlap retracts onto the attaching space.
The two maps from the overlap thus give the attaching maps on
fundamental groups. The intermediate spaces have the finite
[cell structures](cw-complex.md) described for $X$, hence have
[contractible open neighbourhoods](../../theorems/cw-complex-implies-locally-contractible.md)
and are [locally path connected](../../theorems/cw-complex-implies-locally-path-connected.md).

*The surface and the spines.* For the graph $\Theta$ the two
ends are points and the attaching space is discrete. Thus
[Whitehead’s union theorem](../../theorems/aspherical-union.md)
gives asphericity. Each circuit $\gamma_i$ has a retraction
obtained by sending the omitted edge along one of the retained
edges with matching endpoints. The two inclusions of $\Theta$
into $F$ also have a common retraction, collapsing each annulus
onto its circuit. Thus the ends and each component of the
overlap inject on fundamental groups into $F$. The overlap
components are [aspherical circles](../circle/aspherical.md)
up to homotopy. Whitehead’s theorem gives asphericity of $F$.

For $K_b$ add one core and its cylinder at a time. Its power map
is a covering and injects on fundamental groups. The other
attaching map is $\gamma_i$ followed by inclusion of $\Theta$.
The [union theorem for injective attaching maps](../../theorems/aspherical-amalgam.md)
gives asphericity at each stage and preserves injectivity of
the graph inclusion.

*The book and the octagon.* Starting with $F$, attach each
page by the same union theorem, using the
[injections induced by $a_b$](results/boundary-injection.md).
At every stage the original surface still injects on fundamental
groups. This proves asphericity of $D$ and $B$.
Each $s_j$ has a retraction forgetting copy numbers.
Consequently the maps from $F\times D$ to $F\times B$ and to
$K_b\times D$ both induce injections, since $\tau$ is a
homeomorphism. The products are aspherical because sphere maps
and their homotopies are given coordinatewise. Apply the union
theorem successively to the four cylinders, retaining the
injection of the central product at every step. $\blacksquare$
