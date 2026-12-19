---
name: Prisms over aspherical complexes with perfect fundamental groups
parameters: 'a degree $d=2$ or $3$, a choice of whether to include the factor $D$ and a choice of attachments'
conditions:
  - id: two
    statement: '$d=2$'
    lean: '(¬odd = true)'
  - id: three
    statement: '$d=3$'
    lean: '(odd = true)'
  - id: sphere
    statement: '$Y=B_d$'
    lean: '(¬torsion = true)'
  - id: product
    statement: '$Y=B_d\times D$'
    lean: '(torsion = true)'
  - id: plain
    statement: 'there are no oscillating cylinders'
    lean: '(o = true)'
  - id: oscillating
    statement: 'there is at least one oscillating cylinder'
    lean: '(¬o = true)'
  - id: single
    statement: 'there is exactly one attachment'
    lean: '(hf = true)'
  - id: symmetric
    statement: 'there are zero or two attachments'
    lean: '(¬hf = true)'
lean:
  binders: '(odd torsion o hf : Bool)'
  space: TopologyByExample.CWPerfect.Space odd torsion o hf
  module: TopologyByExample.Spaces.CWPerfect
forms:
  subject: a prism over an aspherical complex with perfect fundamental group, with optional attachments
---
## Definition

For a finite partially ordered set $F$, let $|F|$ be the geometric
realisation of its *order complex*. The vertices are the elements of
$F$ and the simplices are its nonempty chains. Order products
coordinatewise. Use the [circle and torus attachments](../torsion-prisms/index.md)
to fix the following notation.

* $A$ has two vertices and two edges, each vertex below each edge.
  Write $a$ for the half-turn swapping the two vertices and swapping
  the two edges.
* $H$ is the reverse of the order defining the
  [four-block Higman complex](../../spaces/higman-four-block-complex/index.md).
  The map $i:A\to H$ identifies the circle with the four points
  $z_1,z_3,z_2,v$ of the gluing circle between blocks zero and one,
  in that order for the two vertices followed by the two edges.
* $D$ is the [torus attachment](../torsion-prisms/index.md) formed
  using the two-sheeted covering of a torus and then attaching a fresh
  copy of the Higman complex along the horizontal circle.

*The complex $B_2$.* Start with two disjoint copies of $H$ and a single
copy of $A$. Label the two copies of $H$ by $0$ and $1$. The only new
comparisons, for $x\in H$ and $u\in A$, are
$$
(0,x)<u\ \Longleftrightarrow\ x\le i(u),\qquad
(1,x)<u\ \Longleftrightarrow\ x\le i(a(u)).
$$
Take the order complex of this double mapping cylinder and realise it.

*The complex $B_3$.* Adjoin a copy of $A$ to $H\times H$ to make an
order $Z$, with additional comparisons
$$
(x,y)<u\ \Longleftrightarrow\ x\le i(u)\ \text{and}\ y\le i(a(u))
\qquad (u\in A).
$$
In both constructions the maps specifying the comparisons are monotone,
so the indicated relations are transitive. Form
$$
B_3=\left|(A\times Z)\cup(Z\times A)\right|
$$
using the induced order in $Z\times Z$.

*The involution.* In $B_2$ exchange the copies of $H$ and act by $a$ on
$A$. On $Z$ exchange the two factors of $H\times H$ and act by $a$ on
$A$. Apply this map to both coordinates in $B_3$. The defining comparisons
are preserved since $a^2$ is the identity. In the second construction
every pair has at least one entry in $A$. Thus neither order involution
fixes a vertex. A fixed point of a realisation would have a nonempty
chain of vertices with positive barycentric coordinates preserved as a
set. An increasing permutation of a finite chain fixes every vertex.
Hence the induced involutions have no fixed points.

*The prism.* Take $Y=B_d$ or $B_d\times D$ for $d=2,3$.
In the product extend the involution by the identity on $D$.
Choose vertices $x,y$ of a cell structure on $Y$ exchanged by a
fixed-point-free homeomorphism $g$ of $Y$. For example, take a vertex
and its image under the involution, keeping the same vertex of $D$
in the product case.

Put $P=Y\times I$ with $I=[0,1]$. Use one of the following four spaces.

* Take $P$ alone.
* Attach an arc by one endpoint to $(x,0)$.
* Attach an [oscillating mapping cylinder](../../spaces/oscillating-cylinder/index.md)
  to a vertex of a cell structure on $P$.
* Attach two such cylinders separately at $(x,0)$ and $(y,1)$.

Use the left endpoint of each cylinder's base as its gluing point.
Give every attachment the quotient topology.

## Description

Each space deformation retracts to $Y$. Lower the height in every
attached cylinder to zero and contract its base to the gluing point.
For an attached arc contract the arc to its gluing point. Then slide
the prism to height zero.

All the spaces are [aspherical](values/asph.md). Their fundamental
groups are [nonabelian](values/nonabelian.md) and
[perfect](values/first.md), meaning that their abelianisations vanish.
The [integral homology of $B_d$](values/first.md) is that of a
$d$-sphere. The extra factor $D$ introduces
[torsion](values/not-homology.md). All the spaces admit a
[continuous self-map without fixed points](values/fpp.md), even
when [every homeomorphism has a fixed point](values/hfpp.md).
