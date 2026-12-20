# CW structures on manifolds

Informal working notes for the two implications with consequent
`cw-complex`. No new classifications or formal proofs are claimed.

## Scope

The manifolds are Hausdorff, second countable and of one fixed finite
dimension. The version allowing a boundary includes the boundaryless
case. A counterexample among closed four-manifolds would refute both
implications. All CW structures below are actual decompositions into
cells with continuous characteristic maps from closed disks,
homeomorphic on their interiors, with finite lower-dimensional
boundary support and the weak topology. There is no requirement that
the boundary of a manifold be a subcomplex. Homotopy equivalence to
a CW complex would leave both questions unanswered.

The existing problem page cites Friedl, Nagel, Orson and Powell, Theorem 3.13 and
Questions 3.14–3.15, for a positive result on closed manifolds in
dimensions at least five and questions concerning compact dimension
four and nonempty boundary. This investigation did not independently verify the
survey.

## A precise reduction to a mapping cylinder

Let M be a nonempty compact n-manifold, possibly with boundary, n > 0.
It is a CW space if and only if one can remove the interiors of finitely
many disjoint collared closed n-balls in its interior and identify the
remaining space with the mapping cylinder of a continuous map from
the disjoint union of their boundary spheres to a finite CW space K
of dimension at most n−1. The newly exposed spheres must be the free
end of this cylinder.

Indeed, compact CW spaces have finitely many cells. No open cell has
dimension greater than n, and every open n-cell is in the interior
by invariance of domain in a chart. The top cells are dense. To see
this, induct on d < n. If the closed d-skeleton contained a nonempty
open set, removing the closed (d−1)-skeleton would leave a nonempty
open set in a disjoint sum of d-cells. No such cell can contain an
open n-ball. Take K to be the (n−1)-skeleton. Excise a small concentric
ball interior in every open n-cell, using its characteristic coordinates.
The remaining annuli, attached by the boundary restrictions of the
characteristic maps, give the cylinder. The induced continuous
bijection is a homeomorphism by compactness and Hausdorffness.
Conversely, each ball together with its annular collar is a
characteristic disk. Its boundary attaches by the given map to K.
All cells are accounted for, and a finite cover by closed cells
gives the weak topology.

For noncompact manifolds one can use the same criterion with a
locally finite family of balls, a locally finite CW base K and a
proper attaching map. Indeed each compact subset of a CW space
meets only finitely many cells. In a locally compact CW space this
gives local finiteness, including of the family of closed cells,
since an open neighbourhood meeting a cell closure meets its
interior cell. Second countability then makes the family countable.
The annular quotient gives the correct topology by the locally
finite closed cover by the annuli images and K. The attaching map
is proper because only finitely many closed cells meet a compact
subset of K. For the converse, the boundary image of each disk
is compact in K and therefore has finite cell support. The free
spheres together with their collars are locally finite near K by
properness, by taking neighbourhoods in K of compact closure and
pulling them back under the cylinder projection. Away from K the
disks are locally finite by the cylinder description and the locally
finite original balls. These closed disks and K now give the weak
topology. Thus an exhaustion by finite homotopy models would still
need control of the actual topology and properness.

There is also a reduction by coverings. A CW structure on a manifold
lifts to any covering space. Lift each characteristic disk in all
possible ways, using simple connectivity of the disk. Interiors
then give exactly the disjoint lifts of the original open cells.
To check local finiteness, take an evenly covered ball U, or a
half-ball, and a smaller neighbourhood with compact closure inside
U. Only finitely many original closed cells meet this closure.
In each corresponding characteristic disk, cover its compact
preimage by finitely many connected relatively open patches mapping
to U. A prescribed sheet over U meets at most one lift of each
patch among lifts of the whole disk, by uniqueness of lifts agreeing
at a point. Thus only finitely many lifted closed cells meet that
sheet over the smaller neighbourhood. This gives both the weak
topology and finite boundary support by compactness. In particular
a noncompact counterexample could not be a covering space of a
manifold already known to have a CW structure.

This argument uses entire sphere boundaries as attaching domains.
It does not imply that a mapping cylinder of an arbitrary
continuous map between two finite CW spaces can be decomposed by
taking one prism over each open cell. For example, compose a rescaled
height function on the 2-sphere with a Hilbert curve whose image on
each nondegenerate interval contains a square with interior. In any
triangulation of the sphere some edge must vary in height, since the
connected 1-skeleton cannot lie in one latitude. Its image therefore
cannot lie in a finite graph embedded in the square.

## Boundary and punctures

An open (n−1)-cell in a manifold CW structure is either in the
boundary or disjoint from it. Relative to this cell the boundary is
closed. Away from the lower skeleton the boundary is locally a
subset of that cell, so is relatively open by invariance of domain.
In lower dimensions the analogous statement fails.

For example, mark a meridian arc in the boundary of a closed 3-ball,
from the south pole q to the north pole p. Use q and the centre as
vertices. Use the open arc from q via p radially to the centre as
one 1-cell. The boundary sphere minus the meridian is an open 2-cell
with the latitude-longitude rectangle as characteristic disk.
The interior of the ball minus the radial segment is an open 3-cell.
Use the quotient of a 2-disk by its boundary onto the sphere, with
the boundary sent to p, for the angular coordinate, and an interval
for the radius. This product is a characteristic 3-disk. Even in this
simple finite CW structure, the boundary contains only part of the
1-cell.

There is a useful positive reduction for spherical boundary
components. Any finite family of prescribed points of a finite CW
complex can be made vertices. For one point inside a k-cell use
induction on k, subdividing an interval directly when k = 1.
In the characteristic disk arrange that the point has coordinate
zero, by a self-homeomorphism. Choose one direction on the outer
sphere and make its attaching image a vertex by induction in the
lower skeleton. Triangulate a small concentric disk with its centre
and the chosen point of its boundary sphere as vertices. Add a
radial 1-cell along the chosen direction from the inner sphere to
its attaching image. The remaining open annulus minus this radial
segment is one open k-cell. Its characteristic disk is the product
of a (k−1)-disk and an interval, using the angular quotient that
collapses the boundary of the (k−1)-disk to the chosen direction.
All old higher-dimensional attaching maps remain valid. Repeating
this operation preserves already chosen vertices.

Omitting the interior of the small concentric disk in a top cell
instead gives a finite CW structure after a small puncture by a
ball. Suppose a compact manifold whose boundary components are
spheres becomes CW on capping them by balls. For n ≥ 2 take a small
puncture in each cap inside an open top cell, possible by the density
proved above, treating the caps successively. The topological annulus
theorem for collared spheres identifies each remaining cap shell with
a collar. Thus the original manifold is CW as well. This conditional
reduction does not remove a general boundary.

## Remaining obstruction

A further approach was to examine the preimages of open 3-cells of
a closed four-manifold under the attaching maps of its top cells.
Duality and compression of separating surfaces might control these
preimages. Even control over all those cells would leave the attaching
maps over the lower skeleton to analyse. In particular, a homology
calculation for a neighbourhood of an open 2-cell cannot justify an
assumption of local flatness. Neither this approach nor the cylinder
criterion settles the general questions.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
