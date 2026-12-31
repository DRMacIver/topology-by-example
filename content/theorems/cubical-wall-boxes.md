---
name: Cubical walls on the frontier of a union of boxes
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Packed.top_sphere
---
## Statement

Let $X$ be a metric space with a finite open cover $(V_i)$ and
a map $\pi\colon X\to\mathbb R^3$ restricting on $V_i$ to an
isometry onto an open set $U_i$, for the maximum norm. Let
$\sim$ be a reflexive symmetric relation on the indices. For
$x\in V_i$ suppose
$$
x\in V_j\quad\Longleftrightarrow\quad
i\sim j\ \text{and}\ \pi(x)\in U_j .
$$
A *cocycle* on this graph assigns $c_{ij}\in\mathbb F_2$ to
adjacent pairs with $c_{ij}+c_{jk}=c_{ik}$ for each pairwise
adjacent triple, allowing repetitions. Suppose every cocycle
has a *potential*, a choice of $p_i\in\mathbb F_2$ with
$c_{ij}=p_i+p_j$ on adjacent pairs.

For each $i$ take a closed coordinate box $P_i\subseteq U_i$
with rational endpoints and positive widths. On each axis all
the lower and upper levels of the boxes together must be
distinct. Whenever $i\sim j$, suppose the interiors of $P_i$
and $P_j$ meet.

Each connected component of the frontier in $X$ of
$$
M=\bigcup_i\bigl(V_i\cap\pi^{-1}(P_i)\bigr)
$$
is a [cubical wall of Euler characteristic two](cubical-wall-cuts.md).

## Proof

*Local form.* Each lifted box is compact, so near a point of $M$
only boxes containing it matter. Each coordinate plane supporting
an incident face belongs to just one box. Prefer the direction
into that box. The occupied octants are then closed under changing
a sign to its preferred value. Their wall describes the frontier.
Active levels are rational, and points active on a given plane
lie in one chart, giving the required injectivity. Each component
inherits the models since the frontier is locally connected.
Thus the components are cubical walls. It remains to compute
their Euler characteristics.

Use a sufficiently fine cubical mesh aligned with all box levels
as in the cutting theorem. The lifted boxes are unions of closed
mesh cubes, called the *occupied cubes*. The frontier consists
of the squares incident to precisely one occupied cube and their
edges and vertices. Call a square *interior* if it has two
occupied cubes, and an edge *interior* if it has four.

*Two potential calculations.* On a rectangular lattice, labels
on nearest-neighbour edges summing to zero around each elementary
square have a potential. Sum along paths from a lower corner
that increase one coordinate at a time. Interchanging consecutive
steps in different directions preserves the sum by the square
condition, so all orders give the same value.

Apply this first to labels on the edges of $M$ summing to zero
around each square of $M$. Each lifted box gives a potential.
On a nonempty overlap the two potentials differ by a constant,
since the overlap is another rectangular grid. Such overlaps
correspond exactly to $i\sim j$. Pairwise adjacent triples have
a common box of positive widths, since pairwise intersecting open
intervals have a common point for a finite family and the charts
identify the lifts. Hence the differences form a cocycle. Subtract
a potential for it from the box potentials to make them agree.
This gives a single potential on all vertices of $M$.

Apply the same reasoning to labels on interior squares, viewed
as edges between centres of adjacent occupied cubes. Require that
the labels sum to zero around every interior edge of $M$. This
is the elementary square condition for the lattice of centres
in each box. Overlaps for adjacent indices and triples contain
whole mesh cubes by alignment and positive widths, so again the
potentials glue. Moreover every adjacent pair of occupied cubes
sharing an interior square lies in one lifted box. Otherwise a
box containing the first cube would end at that square and one
containing the second would start there, contradicting distinctness
of the face levels. Thus the labels on all interior squares are
differences of values on occupied cubes.

*Passing to the frontier.* Start with labels on the edges of
the chosen component summing to zero around each of its squares.
Extend the labels by zero to all remaining edges of $M$. Their
sums around squares vanish on the entire frontier. Write $F$
for the vector of sums on interior squares. On each occupied
cube the sum over its interior squares is zero since each edge
occurs twice among all six faces.

Let $L$ send labels on interior edges to sums on interior squares,
taking zero on the other edges. The kernel of the transpose of
$L$ consists of the interior square labels whose sum around every
interior edge is zero. By the second potential calculation these
are differences of values on occupied cubes. Their scalar product
with $F$ is zero, by summing one cube at a time. Over $\mathbb F_2$
the image of $L$ is the orthogonal complement of the kernel of
its transpose, so $F$ lies in that image.

Add the corresponding interior edge labels to the extended
labelling. This leaves the frontier labels unchanged and gives
zero sums on every square. The first potential calculation now
supplies vertex values, whose restriction gives a potential
on the component. The [edge criterion](cubical-wall-cuts.md)
gives Euler characteristic two. $\blacksquare$
