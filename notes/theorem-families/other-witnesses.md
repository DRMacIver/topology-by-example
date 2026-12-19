# Further counterexample checks

These are informal arguments used only to screen research leads.

## Moving the obstruction up one dimension

The [pinched discs](family-paths.md) have a version with spheres.
Fix $m=1$ or $2$. Inside a convex $(m+1)$-cube $Q$ take a flat
$m$-ball $B$ meeting the outer boundary at just one point $e$ of
$\partial B$. For instance take a small simplex with one vertex on
a face of $Q$ and all other vertices in the interior. Collapse the
whole boundary of $B$ to $p$. In the quotient $D$ the image of $B$
is a sphere, as is the outer boundary of $Q$. They meet only at $p$.

There is a piecewise linear retraction of $Q$ onto $B$ constant at $e$
on the outer boundary. Triangulate the pair compatibly, fix the vertices
of $B$, send the other vertices to $e$, and interpolate in the convex
ball $B$. The straight homotopy to this map fixes $B$ pointwise and
descends to a strong deformation retraction of $D$ onto the inner sphere.

Use the same shrinking chain as for the discs, with piecewise linear
identifications preserving $p$. The outer sphere $L_n$
of $D_n$ is identified with the inner sphere of $D_{n+1}$, and $L_0$
is the inner sphere of $D_1$. These are polyhedral attachments.
Indeed collapsing a subpolyhedron to a point gives a polyhedron, as
one sees by replacing a closed regular neighbourhood by the cone on
its frontier. One can do this compatibly with the inner ball and outer
boundary using a common subdivision. As in the disc argument the space
$X_m$ is compact metrizable. Each tail retracts by deformation onto its
initial inner sphere, using exactly the same dyadic intervals and the
same pasting at each interface. The neighbourhoods of $p$ obtained
by adjoining open collars in finite heads therefore deform onto
$m$-spheres. Each contracts in the next larger tail together with the
collar, since the shared sphere bounds a ball in the preceding piece.
Taking the entire preceding piece inside the prescribed open set
proves $LC$. For $m=2$ these neighbourhoods are simply connected.
Off $p$ the local argument is polyhedral.

Any extension of the identity of $L_n$ over a ball must cover $D_n$,
for $n\ge 1$. Otherwise it misses some interior point of $Q$ off $B$,
by closedness of its image. Projection away from that point gives
a map of the punctured ball to the sphere of degree one on the outer
boundary. Homotope this map to be constant on $B$ by homotopy extension
for the subpolyhedron $B$. Equivalently remove a small open ball
around the missed point disjoint from $B$ and the filling, apply
homotopy extension on the remaining polyhedron, and retract the
punctured ball onto it. Degree on the outer boundary is unchanged.
The map now descends to the punctured quotient. Extend to the left
by a constant and to the right by the retraction of the next piece
and then a constant, just as for the discs. A filling missing that
point would thus extend a degree-one map over a ball.

No neighbourhood of $p$ is contractible in itself. Indeed it contains
some $L_n$, and a contraction would force it to contain $D_n$ and
hence $L_{n-1}$. Descending to $L_0$ is impossible since $L_0$
is a retract of the whole space. For $m=1$ the same argument rules
out any simply connected neighbourhood, using fillings of loops.

Now attach one more closed $(m+1)$-ball along $L_0$ by its boundary.
The enlarged space $Y_m$ is contractible. The deformation retraction
of $X_m$ onto $L_0$ fixes $L_0$ and extends by the identity on the new
ball. The argument for $LC$ and, when $m=2$, local simple connectedness
is unchanged, using the enlarged finite heads.

Delete the centre of the attached ball. The resulting open space
retracts onto $X_m$ by radial projection in the new ball. A filling
of $L_n$ in this open space must still contain all of $D_n$ for $n\ge1$.
Indeed the projected filling contains $D_n$, and points of the interior
off the marked ball have unique preimages. Closedness of the filling's
image gives the rest. No neighbourhood of $p$ inside this open set can
be contractible, by descent to $L_0$ again. For $m=1$ none can be
simply connected.

Thus $X_2$ is locally simply connected and $LC$, but lacks even a
single contractible neighbourhood at $p$. Both $Y_1$ and $Y_2$
are contractible and $LC$. The first lacks local simple connectedness.
The second is locally simply connected but lacks a contractible open
basis.

## A perfect torsion-free group

Start with a bouquet of two circles. At each stage double the number
of generators and send each generator to the commutator of its own
pair of new generators. These maps of free groups are injective,
since reduced products of nonzero powers of successive distinct
commutators use disjoint alphabets in adjacent blocks and cannot cancel.
The mapping telescope of the corresponding bouquet maps has fundamental
group the direct limit. Every loop and homotopy has bounded height and
each finite telescope retracts onto its last bouquet. The group is
nonabelian and torsion-free, yet its abelianisation vanishes because
every stage maps to commutators. Thus first homology vanishes.

Adjoin an isolated unit by disjoint sum. Let multiplication on the
original component be constant, and multiply by the unit on either
side by the identity. The pieces are clopen, so this is a continuous
unital multiplication. The properties of the fundamental groups and
first homology just used persist. The telescope is locally path
connected, as one sees using the cellular models of the maps.

For a finite group variant replace the telescope by the presentation
complex of the alternating group on five letters, again adjoining an
isolated unit. The complex is locally path connected. Its fundamental
group is finite, nonabelian and perfect, since its commutator subgroup
is nontrivial and normal and the group is simple. This time the group
has torsion, while first homology is still trivial.

## Weight and density

For a compact example of cardinality continuum and weight greater
than continuum, take a discrete set $D$ of cardinality continuum and
adjoin two points. One sees cofinite subsets of $D$, the other a
uniform ultrafilter on $D$ extending the filter of complements of
sets of size less than continuum. Each can omit the other. This is
compact by the cofinite neighbourhoods. The ultrafilter has no base
of size at most continuum. Recursively choose two fresh points of
each proposed base member and split the two chosen sets to opposite
sides of a partition of $D$. Neither side can then belong to the
ultrafilter. Finally add a generic point by adjoining it to every
open set, including the empty set, and allowing the empty set as well.
This preserves compactness and the weight lower bound by restriction
and makes every two nonempty open sets meet. The open singleton of the
new point alone is a π-base.

For a different obstruction use a cube of two-point discrete factors
with more than $2^{\mathfrak c}$ coordinates. This compact Hausdorff
group is homogeneous. It has the countable chain condition by the
finite-support delta-system argument. In any uncountable family of
basic open boxes, restrict to uncountably many whose supports have
a common pairwise intersection, then to boxes agreeing on that finite
root. Two such boxes intersect. For any family of at most continuum
many points, two coordinates agree on all those points. The family
misses the open set prescribing different values there.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
