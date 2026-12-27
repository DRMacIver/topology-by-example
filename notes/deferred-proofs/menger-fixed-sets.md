# Prescribing the fixed set on the Menger curve

Y. Iwamoto's [Tsukuba thesis](https://tsukuba.repo.nii.ac.jp/record/10520/files/1.pdf)
*Structure of Menger manifolds and transformation groups*, Theorem 6.1.1,
gives the positive answer to 0914 by taking the two-element group. Here is
a direct construction in the ternary model. It works for every closed set
$A$, including the empty set.

## Involutions of finite nerves

Use finite connected graphs with a loop at each vertex. A projection
preserves edges, lifts edges and has nonempty connected fibres.
The inverse image of a connected set is connected. Indeed a separation
would separate entire fibres and then project to a separation downstairs.

Take successively finer finite closed covers by connected sets, called
cells. Each cell is the union of its children. No three cells intersect,
and two distinct cells that meet have at least two common points. The mesh
tends to zero. Record intersections by edges of the nerve. Unions over
fibres of graph projections give grouped covers. We use one extra property.
In any connected cluster of cells we can join two disjoint compact sets of
external contact points by two disjoint continua in the cluster, one
containing each set.

An arbitrary finite graph projection onto a grouped nerve can be realised
by grouping a finer cover. To see this, contract adjacent pairs in the
fibres, one pair at a time. Reversing a contraction amounts to splitting
a single cell. Assign to each side the entire contacts it alone must have.
For a shared neighbour assign one distinct point to each side. All these
requirements are disjoint. Join them by the two continua above and take
the mesh smaller than their distance. The fine cells meeting each continuum
form a connected set of vertices. Extend the two disjoint sets to a
partition into connected pieces by attaching vertices along edges. The
pieces meet, and the assigned contacts give precisely the required edges.

Start with a single cell. Maintain a nerve involution $t$ such that moved
vertices are disjoint from their partners and every cell meeting $A$ and
all its neighbours are fixed. Take a sufficiently fine cover with nerve
projection $p:Q\to P$ to the previous nerve. Cells meeting $A$ or
neighbouring one are called near. They project to cells meeting $A$, by
compactness and finiteness.

Use pairs $(x,y)$ in $Q^2$ with $p(y)=t(p(x))$. Require $x=y$ over
vertices fixed along with all their neighbours. Join pairs by coordinatewise
adjacency. The first projection has connected fibres and lifts edges. Use
diagonal lifts when the extra requirement applies. Otherwise lift the edge
between the two images under $t$. Replace each pair by a four-cycle, except
for near cells, where the pair is diagonal and stays a singleton. Across an
edge require adjacency of the cycle coordinates when both cycles are
present. Swap the pair and rotate each four-cycle by half a turn.
This involution lifts $t$, moves every vertex away from its partner
except over near cells, and fixes the required neighbourhood of $A$.
Realise the projection by a grouped cover and repeat.

The unions of the products of paired cells form nested symmetric compact
relations with full domain. A point lies only in cells whose partners
meet, so the limiting relation is single valued. It gives a continuous
involution by the closed graph theorem for compact spaces. Every point
of $A$ is fixed. Each fixed point lies in fixed cells, hence within twice
the fine mesh of $A$ at every stage.

## Cells on the curve

Take the dual boxes centred at vertices of the ternary grid. Their side
length is the grid spacing. The middle-third rule excludes triple
intersections. At a contact, in the coordinates of an incident retained
cube, one coordinate is halfway along an edge. Taking both transverse
coordinates at the corner, or both a quarter of the way in from the
corner, gives distinct points of contact. The quarters belong to the
Cantor set.

In each box and incident cube, put one anchor at the chosen corner and a
second one a quarter of the way in from that corner in all coordinates.
Use the two kinds of anchors to build two disjoint systems of paths.
Change one coordinate at a time. Two coordinates stay fixed at Cantor
points in the cube, so the entire segment lies on the curve. In one
system two coordinates are triadic rationals. In the other two have odd
numerator over four times a power of three. The systems cannot intersect.

The retained cubes incident at a vertex are connected by moves across
faces. The two choices of lower endpoint in a coordinate have comparable
sets of middle ternary digits, since carrying only interchanges zeros and
twos away from a single place. First move towards the choice with fewer
middle digits in each coordinate. Such a move never creates a simultaneous
pair of middle digits. This connects all the choices to a common one.
Spokes to common faces join anchors for each such move. Spokes to the
midpoint planes join across neighbouring boxes in the same cluster.

The children of a box have connected nerve. Each fine vertex and the
central child are corners of a retained corner cube in the preceding
grid, and we may walk along its edges. Each anchor persists as a child
anchor. To reach a prescribed compact subset of a cluster, start with
all anchors of one kind joined inside the cluster away from external
contacts. At every stage join the anchors of all children of the cells
meeting the prescribed set. Each added piece touches the preceding one
and stays within the preceding mesh of that set. Closure adds only points
of the prescribed set and reaches all of it. Taking the whole cell proves
its connectedness. Taking two disjoint compact sets of external contacts
and using the two distinct anchor systems proves the extra property.

The general construction is
`GraphInvolutions.Resolution.exists_involution`. Its application is
`MengerCells.exists_involution`. The identification of the nested cubes
with the forbidden middle intervals uses the outer ternary digits at
endpoints.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
