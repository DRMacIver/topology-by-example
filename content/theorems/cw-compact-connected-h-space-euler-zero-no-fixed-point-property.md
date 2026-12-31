---
name: Compact connected CW H-spaces of Euler characteristic zero fail the fixed-point property
kind: implication
hypotheses: [cw-complex, compact, connected, h-space, euler-characteristic-zero]
conclusion: ~fixed-point-property
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_hSpace_eulerZero_not_fixedPointProperty
---
## Statement

Every [compact](../properties/compact.md) [connected](../properties/connected.md)
[CW-complex](../properties/cw-complex.md) admitting an
[H-space structure](../properties/h-space.md) and having
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
fails the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Suppose that such a space $X$ has the fixed-point property.
The H-space unit gives a point of $X$. By the
[finite cover theorem for H-spaces](h-space-finite-closed-cover.md), in any
finite closed cover by nonempty path connected CW-complexes meeting pairwise
in finite sets, one member has both Euler characteristic zero and the
fixed-point property. We construct a cover in which every member of Euler
characteristic zero admits a fixed-point-free map.

*Grouping the cells.* Compactness gives finitely many cells. Indeed, a
set meeting each open cell at most once, and every subset of such a set,
meets each closed cell in a finite set by closure finiteness. It is
therefore closed by the weak topology. Choosing one point per open cell
gives a compact discrete space.

Write $G$ for the graph of vertices and edges. Call the cells of dimension
at least two *higher cells*. For each such cell of dimension $m_i$ write
$E_i$ for the open cell, $D_i$ for its closed characteristic image and
$a_i$ for the attaching map on its boundary sphere $S^{m_i-1}$.
Each such sphere is path connected and locally path
connected. A path *lifts* through $a_i$ if it is $a_i$ composed with a
path in that sphere.

Say $a_i$ *reaches* an open interval of an open edge if every nonempty
open subinterval contains a path with distinct endpoints lifting through
$a_i$. Then the whole interval is in the compact image of $a_i$. A
lifted path in the open edge with distinct endpoints gives such an
interval between them. Indeed, to stay within a prescribed subinterval,
take the part of the path from the last visit to a chosen level before
the first visit to a second level, choosing both levels inside it.

Join two higher cells in either of the following cases.

- A path in $E_i$ with distinct endpoints lifts through $a_j$, or the
  same holds with $i,j$ exchanged.
- Both attaching maps reach a common open interval of an edge.

A *block* $B$ is a connected component of this finite graph of higher
cells. The union $K_B=\bigcup_{i\in B}D_i$ is compact and path connected
since each join gives an intersection.

*The part of a block on the graph.* For $i\in B$, let $A_i$ be the
union of the $D_j$ for $j\in B$ of dimension strictly below that of $i$.
If $a_i$ is nonconstant, then
$$
a_i(S^{m_i-1})\subseteq G\cup A_i.
$$
Otherwise, among the open cells meeting the image outside this closed
set choose one $E_j$ of greatest dimension. Near a point of intersection
there, the image stays in $E_j$. Indeed, delete $G\cup A_i$ and the
closed cells of all the other candidates. They miss the point since
a cell boundary lies in strictly lower dimensions. There is a path
with distinct image endpoints in this neighbourhood. To see this, the
fibre of the chosen point is closed and proper in the connected sphere,
so some member of the fibre is not interior to it. Take a small path
connected neighbourhood of that member in the preimage. This gives a
join, whence $D_j\subseteq A_i$, a contradiction.

On any open edge the trace of $K_B$ has finite frontier relative to
that edge. Add the $D_i$ of $B$ in nondecreasing order of dimension.
Suppose the previous union $A$ has trace with finite frontier. Cutting
at these frontier points leaves finitely many intervals, each entirely
covered or entirely missed by $A$. On a missed interval $J$, the new
trace is the trace of $a_i$. A constant attaching map adds at most one
point. Otherwise its image lies in $G\cup A$, in which each open
subinterval of $J$ is open. If $u<v$ in $J$ both miss the new trace
and $(u,v)$ meets it, the whole image lies in $(u,v)$. Indeed, the
preimage of $(u,v)$ is open and also closed since it is the preimage
of $[u,v]$.

This allows at most two new frontier points in $J$. Suppose
$x<y<z$ are three such frontier points. Since the trace is closed,
it contains all three. Take a missing point $t\in(x,z)$ near $y$. If $t>y$, take a missing point in $J$ below $y$ near $x$.
The interval between those missing points contains $y$ and misses $z$.
If $t<y$, take a missing point above $y$ near $z$, obtaining an interval
containing $y$ and missing $x$. Both contradict the preceding observation.

Within any open interval covered by $K_B$, the union of intervals
reached by some $a_i$ with $i\in B$ is dense. In any open subinterval
choose a point missing the finitely many constant attaching images.
Choose a cell $i$ of least dimension in $B$ whose closed image contains
that point. Its attaching map hits the point and is nonconstant. On a
smaller interval missing $A_i$, the same fibre argument as above gives
a path with distinct endpoints lifting through $a_i$, since the
interval is open in $G\cup A_i$. This proves density. Distinct blocks
therefore cannot cover the same open interval, since two dense open
subsets of it intersect and would give a join.

*The finite cover.* Subdivide each edge at the frontier points for all
blocks and at the images of constant attaching maps on the edge.
Every new open segment is covered by exactly one block or missed
by all. Let $P$ consist of the vertices, the cuts and the remaining
constant attaching images. Outside $G$, the inclusion for the attaching maps,
applied in order of increasing dimension, gives
$$
K_B\setminus G\ \subseteq\ P\cup\bigcup_{i\in B}E_i.
$$
Thus distinct $K_B$ meet only in $P$.

The set $G_B=K_B\setminus\bigcup_{i\in B}E_i$ is a finite graph.
It consists of the closed segments covered by $B$ and the points of
$P$ in $G_B$, with those points as vertices.
Each vertex lies in some $a_i$-image for $i\in B$. In particular
$G_B$ is nonempty, since it contains the attaching image of a cell
of least dimension in $B$.

Attach the cells of $B$ to $G_B$ in nondecreasing dimension to recover
$K_B$. Each boundary goes to $G_B$ or into earlier open cells by the
dimension condition. Each stage has the required quotient topology,
since the finitely many characteristic disks are compact and the target
is Hausdorff. Thus every stage is a finite CW-complex.

Take the $K_B$, the remaining closed segments and the individual
points of $P$ as the cover. Distinct members meet only in $P$. A
remaining closed segment is either an arc or a circle according as
its endpoints differ or coincide. An arc and a point have Euler
characteristic one, and a circle admits a rotation without fixed
points. Consequently some $K_B$ has Euler characteristic zero and
the fixed-point property.

*Signed fixed sets.* We will deform the identity on $K_B$ to a map
without fixed points. Write $Y_0=G_B$ and $Y_i$ for the stage after
attaching cell $i$, numbering the cells $1,\ldots,n$ in the order
above. We maintain a map $f$ on the current stage $Y$, with a
[homotopy](../glossary/homotopy-and-retract.md) from the identity to
$f$ stationary on the entire fixed set of $f$. This set will be
the disjoint union of finitely many compact sets of the following form.

Let $I=[0,1]$ and put $[u]=\max(0,\min(1,u))$. Take continuous
$b\colon I\to Y$ and $c\colon Y\to\mathbb R$, and put $d=c\circ b$.
Require $f(y)=b([c(y)])$ near
$$
K=b\bigl(\{t\in I:d(t)=t\}\bigr).
$$
Give $K$ sign $+1$ if $d(0)>0$ and $d(1)<1$, and sign $-1$ if
$d(0)<0$ and $d(1)>1$. These are the two cases we use. In particular
a locally constant fixed point has sign $+1$, using $c=1/2$.

Every [finitely additive assignment](lefschetz-finite-additivity.md)
of the Lefschetz number to subsets gives $K$ its sign. Compare $f$
near $K$ with $y\mapsto b([c(y)])$ on the whole space. This map
factors through $I$, so is homotopic to a constant and has Lefschetz
number one. A fixed point must be $b(t)$ with $[d(t)]=t$, by taking
$t=[c(y)]$. In the positive case the whole fixed set is therefore $K$.
In the negative case it also fixes $b(0)$ and $b(1)$, distinct points
outside $K$ where it is locally constant. Each contributes one by
comparison with a constant map. The contribution of $K$ is then
$1-1-1=-1$.

Each $K$ is assigned to a later cell $j$. Its path $b$ must lift
through $a_j$ and lie in a contractible open set of $Y_{j-1}$.
Such open sets exist [about every point](compact-cw-pointed-neighbourhood.md),
so any sufficiently short restriction about a given parameter of a
lifted path suffices.

*Balancing the signs.* On $G_B$ assign one positive fixed point at
each vertex to a cell whose attaching map hits it. On each edge
assign one negative set to a cell reaching an interval near the
right endpoint. Write $q_j$ for the sum assigned to $j$. The following
construction permits two sorts of additional assignments.

1. If $a_i,a_j$ reach a common interval, add a negative set for one
   and a positive point for the other in that interval.
2. If a varying path in $E_i$ lifts through $a_j$, then $i<j$.
   When attaching $i$, create a set of either sign assigned to $j$.

Here a varying path has distinct endpoints. A common interval on
an original edge still has a subinterval in some edge of $G_B$,
since it is covered by $K_B$ and only finitely many cuts were made.
For each pair with a common interval reserve a smaller such interval
away from the right endpoints before making the initial edge assignments.
The density proved above lets us make those assignments farther right.
Any finite number of requests in the reserved intervals can use
pairwise disjoint smaller intervals, by choosing distinct points first.

To realise the graph assignments, fix each vertex and map each edge
along itself. Use its coordinate $x\in I$. In a reserved subinterval
choose a lifted path of edge coordinates $b$ for the negative set,
oriented so that $b(0)<b(1)$. Choose a point $p>b(1)$ of the same
subinterval reached by the positive recipient, taking $b$ in a left
portion of the subinterval. For the last negative set on the edge
use $p=1$ instead. Choose $b(0)<l<r<b(1)$. On $[l,r]$ use
$$
x\longmapsto b\bigl((x-l)/(r-l)\bigr).
$$
Interpolate linearly from value $0$ at $b(0)$ to $b(0)$ at $l$,
and from $b(1)$ at $r$ to $p$ at $b(1)$. Stay constant at $p$
until just past $p$, then return linearly to $0$ within the reserved
subinterval. When $p=1$ stay at $1$ to the endpoint. Elsewhere
use value $0$. These formulas agree at the joins. The two linear
approaches stay strictly below and strictly above the diagonal,
respectively, and the return stays below it. Thus the only interior
fixed sets are the prescribed ones. For a negative set the coordinate
$c(x)=(x-l)/(r-l)$ extends from the compact path image and a closed
neighbourhood of the fixed set by Tietze extension. The map is
constant near each vertex. Linear interpolation on the edges gives
the required stationary homotopy.

In particular, using only the initial assignments gives
$\sum_j q_j=\chi(Y_0)$ by the signed calculation, since the
Lefschetz number of a map homotopic to the identity is the alternating
sum of the [Betti numbers](../glossary/singular-homology.md). Define
$$
w_j=\chi(Y_j)-\chi(Y_{j-1})+q_j.
$$
These integers sum to $\chi(K_B)=0$. For a request of the first
sort add its two signs to the corresponding $w$'s. For a request
of the second sort of sign $\sigma$ subtract $\sigma$ at $i$ and
add it at $j$. Thus each join allows transfer of a unit in either
direction. Because the block is connected, finitely many requests
make every $w_j$ zero. For instance transfer each nonzero amount
along a path to a fixed cell. The amount left there is the total,
which is zero.

Use the resulting graph assignments. When cell $i$ is attached,
discard the sets assigned to $i$ and create the sets prescribed
in $E_i$. The zero equation at $i$ says that the signs created
sum to the signs discarded plus $\chi(Y_i)-\chi(Y_{i-1})$.
Consequently the retained and new signs sum to $\chi(Y_i)$.
It remains to justify this step geometrically.

*Passing through an attaching map.* Put $Y=Y_{i-1}$ and write
$a\colon S^{m-1}\to Y$ for $a_i$. Here $m\ge 2$. Use the maximum
norm and write $D(rs)$ for the point of $Y_i$ at radius $r$ in
direction $s$, so $D(s)=a(s)$. Let $H$ be the stationary homotopy
from the identity of $Y$ to $f$.

On disjoint open neighbourhoods of the fixed sets to be discarded,
$f$ lifts to the sphere. Indeed if $b=a\circ v$, use
$q(y)=v([c(y)])$. Choose a continuous $\lambda\colon Y\to I$ equal
to one near these fixed sets and supported in the chosen neighbourhoods,
which we take disjoint from all retained sets. Follow $H$ by the
deformation
$$
P_u(y)=D\bigl((1-u\lambda(y))q(y)\bigr),\qquad 0\le u\le 1,
$$
keeping $f$ wherever $\lambda=0$. The formulas agree there. On $Y$
the final fixed points are precisely the retained sets.

The following observation controls fixed points introduced in the disk.
If $y=a(s)$, $\lambda(y)>0$ and $q(y)=s$, then $f(y)=a(s)=y$.
Thus $y$ belongs to a discarded fixed set and $\lambda(y)=1$.
These directions form a compact set $L$, since we may replace
$\lambda(y)>0$ by $\lambda(y)=1$ in its definition.

Choose $0<R<r_0<r_1<r_2<1$ with the closed ball of radius $R$
large enough to contain all the later insertions in this cell.
These finitely many compact insertions, described below, may be
chosen first. Keep this inner ball stationary. On each radius interpolate
the output radius linearly from $R$ at $R$ to $1$ at $r_0$ and
keep it at $1$ beyond. Straight interpolation deforms the original
disk to this map fixing the boundary. Then, in the annuli
$[r_0,r_1]$ and $[r_1,r_2]$, run the paths $t\mapsto H(t,a(s))$ and
$u\mapsto P_u(a(s))$ in succession, staying at the terminal value out to
the boundary. In its annulus let the first path pause on the first
and last thirds of its parameter interval. This extends the deformation
on $Y$, with the same pauses. At intermediate
time stop the concatenated path at that time wherever the radial
parameter would run farther. All formulas descend under the attachment
since they agree at $r=1$.

Near $L$ we replace $t\mapsto H(t,a(s))$, relative to its endpoints,
by the image under $a$ of the normalised chord from $s$ to $q(a(s))$,
obtained by dividing each point of the chord by its norm. The
endpoints agree since $a(q(a(s)))=f(a(s))$ there. On $L$ these two
paths are constant at $a(s)$ by stationarity and the definition
of $L$, and $\lambda(a(s))=1$ on a neighbourhood. For
the directions belonging to each discarded set, both paths therefore
remain in its chosen contractible open set of $Y$ on a neighbourhood
of those directions. This follows from compactness of $I$ and
continuity, since the chord is nonzero near $L$. Take these
neighbourhoods disjoint for the different discarded sets.

Two continuous families of paths in a contractible space with matching
endpoints are homotopic through such families relative to the endpoints.
Give the second path the same pauses on the first and last thirds of $I$. Apply a contraction
to the first path, up to time $\min(3t,1,3-3t)$ at parameter $t$.
The resulting path depends only on the endpoints. Reverse the same
procedure for the second path. Use a continuous cutoff in the directions
to make the full change near $L$ and leave the original path unchanged
outside the chosen neighbourhoods.

Choose a continuous $\eta\colon S^{m-1}\to I$ equal to one on $L$
and supported where this replacement is complete and $\lambda(a(s))=1$.
There lift the chord to radius $1-\eta(s)$ in the disk, with the same
pauses. In the following annulus use direction $q(a(s))$ at radius
$(1-\eta(s))(1-u)$ at time $u$ of the second path. Interpolate the
output radius from $R$ to $1-\eta(s)$ between $R$ and $r_0$.
Increasing $\eta$ from zero by scalar multiplication gives a homotopy
fixing the inner ball, the boundary values and the retained fixed sets.

The resulting map sends the connected open set
$$
W=\{r<r_0\}\ \cup\ \{0<r<r_2,\ \eta(s)>0\}
$$
into the open cell. This set contains every fixed point in that cell.
Indeed, at $r\ge r_2$ an interior fixed point would require $q(a(s))=s$
and $\lambda(a(s))>0$, forcing output radius zero. At $r_0\le r<r_2$
with $\eta(s)=0$ the first path lies in $Y$, and coincidence during
the second requires $s\in L$, again impossible. The fixed set in
$W$ is compact, being the fixed set in the closed ball of radius $r_2$.
Near each retained set the terminal collar extends its formula
$b([c(y)])$ by projection to $y=a(s)$. Extend the real coordinate
$c$ from $Y$ and a closed outer collar by Tietze extension, so that
the same model holds in the new space.

*Inserting the new signed sets.* Use coordinates identifying the
open cell with $\mathbb R^m$. For each request there is a varying
path in it lifting to the required later sphere. Choose subpaths
with distinct endpoints in pairwise disjoint small coordinate boxes,
also lying in the required contractible neighbourhoods in the future
stages. Such choices are possible even with repeated paths. Each
nonconstant path takes infinitely many values, and for each value
some point of its fibre is not interior to that fibre. First choose
such parameters with distinct images, then shrink around them.

For each resulting path $b$, use an affine coordinate $z$ in one
direction so that $z(b(0))=-2$ and $z(b(1))=2$. Choose a closed box
$Q$ with $-1\le z\le1$ and with all transverse coordinates of $b$
strictly between the corresponding faces. This box can lie in the
chosen small coordinate box by using a direction in which the
endpoint coordinates differ. For negative sign use $c=1/2+z$ and
for positive sign use $c=1/2-z$. Extend $c$ from the box and path
image. On $Q$ prescribe $b([c(x)])$. Its fixed points there are
exactly $K$, since the clipped endpoint values are outside $Q$
and $d(t)=t$ implies $|z(b(t))|\le 1/2$. Thus $K$ is in the
interior of $Q$. Interpolate to the previous map in a slightly
larger box by a cutoff, using the open cell coordinates. Take all
these boxes inside the stationary inner ball. This homotopy fixes the
new sets throughout, since both maps fix them.

*Deleting the remaining fixed points.* Remove the closed boxes $Q$
from $W$ to obtain $V$. It is open and connected. Indeed, $W$ is
star-shaped in the disk. Join two points of $V$ by a path in $W$.
For each box it meets, choose a slightly larger box in $W$ missing
the two endpoints of the path and all the other boxes. Between first
entry and last exit from the larger box divert the path along
its boundary. These boundaries are
path connected since $m\ge 2$. The fixed set in $V$ is compact,
as there are no boundary fixed points of the boxes. The map still
takes $V$ into the open cell.

Concentrate these fixed points in an open coordinate ball $U$ with
closure in $V$, centred at $z$. In the open cell coordinates let
$D_0(x)$ be the displacement of the map at $x\in V$. Changes to
$D_0$ with compact support in $V$ give homotopies by interpolation.
By the [common-centre chart argument](manifold-move-compact-subset.md)
in the connected open set $V$, finitely many charts centred at $z$,
each defined on $\mathbb R^m$ with image in $V$, have open half
balls covering the compact fixed set in $V$.

At each step keep all zeros in $V$ in $U$ or the remaining open
half balls. On the next chart $e$ take the current field $D_0(e(x))$
on the closed unit ball. The part outside the preimages of $U$ and
all remaining open half balls, including the current one, is compact
and free of zeros. Approximate the boundary field by a nonvanishing
field, cone it to zero at the centre, and interpolate to the original
field in a thin outer collar as in the
[half-ball construction](manifold-move-compact-subset.md).
Take the approximation and collar errors smaller than the positive
lower bound of the old norm on that compact part if it is nonempty.
The new field has no zero on the half ball except its centre, and
none on the compact part. This proves the assertion for the next
step. All changes are in the displacement in the original open cell
coordinates, even when the domain chart is $e$.

Now all fixed points outside $U$ are the retained and new signed
sets, with their formulas unchanged near them. Their signs sum to
$\chi(Y_i)$, the Lefschetz number of the map by homotopy invariance.
Thus every finitely additive assignment gives the exterior of $U$
the whole Lefschetz number. The boundary is fixed-point-free, and
the map sends the closed ball into the same open cell chart.
After translating and rescaling coordinates, extend the coordinate
formula from the closed ball by Tietze extension and apply
[relative removal in a chart](relative-chart-fixed-point-removal.md).
This deletes the fixed points in $U$ without changing the exterior.
The homotopy on the ball can be taken by straight interpolation in
the chart, so the retained and new fixed sets stay stationary.

This completes the attachment step. At $Y_n=K_B$ there is no later
cell to which a signed set could be assigned. The resulting map
therefore has no fixed point, contradicting the choice of $K_B$.
$\blacksquare$
