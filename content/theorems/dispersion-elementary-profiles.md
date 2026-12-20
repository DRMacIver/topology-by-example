---
name: 'At least 3,093 combinations of sixteen properties including countable dispersion'
kind: general
status: lean
lean: TopologyByExample.Pilot.slice_card
concerns:
  properties:
    - alpha-1
    - baire
    - countable-dimensional
    - countable-pi-weight
    - finitely-generated-homology
    - has-countable-dispersion-set
    - locally-arc-connected
    - semilocally-contractible
    - strongly-paracompact
    - subparacompact
    - torsion-free-fundamental-group
    - trivial-first-homology
    - weight-at-most-c
    - arc-connected
    - fixed-point-property
    - has-cut-point
---
## Statement

At least $3\,093$ distinct combinations of truth values occur among
topological spaces for the following sixteen properties.

* The [$\alpha_1$ property](../properties/alpha-1.md),
  [Baireness](../properties/baire.md),
  [countable dimension](../properties/countable-dimensional.md),
  [countable $\pi$-weight](../properties/countable-pi-weight.md)
  and [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).
* Having a [countable dispersion set](../properties/has-countable-dispersion-set.md)
  and [semilocal contractibility](../properties/semilocally-contractible.md).
* [Strong paracompactness](../properties/strongly-paracompact.md)
  and [subparacompactness](../properties/subparacompact.md).
* [Arc connectedness](../properties/arc-connected.md)
  and [local arc connectedness](../properties/locally-arc-connected.md).
* [Finitely generated total homology](../properties/finitely-generated-homology.md),
  [trivial first homology](../properties/trivial-first-homology.md)
  and [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).
* The [fixed-point property](../properties/fixed-point-property.md)
  and having a [cut point](../properties/has-cut-point.md).

## Proof

*Joining spaces by intervals.* Join closed points of two spaces by a
copy of $[0,1]$ and take its midpoint as a closed point for the next
join. For each of the first nine properties the joined space has the
property exactly when both ends do. For the covering properties use
[star-finite refinements](wedge-strongly-paracompact.md) and
[sequences of refinements](wedge-subparacompact.md) twice, attaching
one end of the interval at a time. Conversely pull an open cover back
along the retraction onto either end, then restrict the refinements to
that end. Intersections can only disappear and unique coverage persists.
The argument with two successive wedges also applies to
[$\alpha_1$](wedge-alpha-1.md), [countable $\pi$-weight](wedge-countable-pi-weight.md)
and [countable dispersion sets](wedge-has-countable-dispersion-set.md).
For semilocal contractibility, retract onto either end in one direction.
In the other, collapse a short collar onto the attachment point before
contracting the inclusion of its neighbourhood. Baireness can be tested
on the dense open union of the punctured ends and the open interval,
restoring isolated attachment points separately. For countable dimension
combine the countable covers of the three pieces. For weight extend
basic neighbourhoods of each attachment point by rational collars.
Both dimension and the weight bound pass to subspaces.

The [fixed-point property](bridge-fixed-point.md) also holds exactly
when both ends have it. Joining connected spaces gives a cut point at
the midpoint. Include the [Sierpiński space](../spaces/sierpinski-space/index.md)
as one end. Its two points cannot lie on an embedded arc together since
their two-point subspace is not Hausdorff. Every neighbourhood of its
closed point contains both. This forces failure of both arc properties
throughout the first part of the count.

*Independent choices.* Start with one-point spaces and use the following
substitutions. Each changes just the indicated one of the first nine
properties.

* The [countable star](../spaces/countable-star/index.md) fails $\alpha_1$.
  Use one sequence tending to the centre on each spoke. A neighbourhood
  of the centre can omit one chosen noncentral point on every spoke.
* Use [open extensions](../operators/open-extension.md) of the rationals,
  the [Rubin–Schori–Walsh space](../spaces/rsw-space/index.md) and a
  discrete space of size $\mathfrak c$ to lose Baireness, countable
  dimension and countable $\pi$-weight respectively.
* For weight use the open extension of a sequence of isolated points
  with $2^{\mathfrak c}$ distinct limits. Each limit has a neighbourhood
  base consisting of that limit together with a tail of the sequence.
  The limits form a discrete subspace while the isolated points still
  give a countable $\pi$-base.

There are three choices for the covering properties. Keep both, or take
the [closed extension](../operators/closed-extension.md) of a two-point
discrete space to lose subparacompactness, or of a countably infinite
discrete space to lose both. All nonempty open sets in such an
extension contain the added point. A cover by the complements of two
distinct old points therefore forces multiplicity at least two there in
every open refinement. A star-finite refinement can only be finite.
In the infinite case the pairs consisting of the added point and one old
point form a cover with no finite subcover.

There are four choices for dispersion and semilocal contractibility.
A point has both properties. A square has only the second since a
countable set misses an entire horizontal interval. The
[closed topologist's sine curve](../spaces/closed-topologists-sine-curve/index.md)
has only the first. Its two path components are intervals and the limit
segment is not open, whereas semilocal contractibility makes path components
open. To obtain a dispersion set remove countably many points dense
in each interval, including points on the graph with a dense set of
horizontal coordinates. Horizontal projection of a connected remainder
must be constant, and each remaining vertical section is totally disconnected.
Use the plain corner construction below to lose both properties.

*Counting the joins and sums.* This gives $2^5\cdot3\cdot4=384$
choices. The pieces used so far have the fixed-point property, finitely
generated total homology, trivial first homology and torsion-free
fundamental groups. These algebraic properties persist here. Two open
collars covering a join have contractible intersection, so Mayer–Vietoris
gives a direct sum in positive degrees and a quotient of the sum in
degree zero. The simply connected pieces remain simply connected under
joining by van Kampen. Include any optional real line before the sine
curve. Attach the sine curve last at a point of its limit
segment when required. The graph component stays separate for paths
and is contractible. The other component is a join ending in an interval.

On a finite disjoint sum the first nine properties hold exactly when
they hold on every clopen summand. For the covering properties combine
refinements at each index. For the remaining properties use the open
summands separately and take finite unions of the bases, covers or
dispersion sets where appropriate. Homology splits as a direct sum and
each loop and its homotopies lie in one summand.

For each of the $384$ choices take the following six possibilities.

* Keep the join, join a real line to lose the fixed-point property,
  or take the disjoint sum with one point to lose both the fixed-point
  property and the cut point. Translation on the line has no fixed point.
  A disconnected space admits a fixed-point-free map interchanging
  points on the two sides of a separation.
* Alternatively take the disjoint sum with a circle, with countably infinitely
  many isolated points, or with both. These give the three other pairs
  of truth values for finite generation of total homology and vanishing
  of first homology.
  The circle contributes $\mathbb Z$ in degree one and the isolated
  points give infinite rank in degree zero. All three sums are disconnected.

For the $192$ choices without a countable dispersion set, the
[real projective plane](../spaces/real-projective-plane/index.md) gives
four more possibilities. It introduces torsion in the fundamental group
and nontrivial first homology. The plane is a retract after joining,
so both obstructions persist. It has the
[fixed-point property](../spaces/real-projective-plane/fixed-point-property.md).
Join it by an interval, with or without
the real line, to retain a cut point with either fixed-point behaviour.
Alternatively take it as a disjoint summand, with or without countably
infinitely many isolated points, to lose the cut point with either
finite generation behaviour. These choices give
$384\cdot6+192\cdot4=3\,072$ distinct combinations.

*Corners and squares.* For the remaining spaces the first five properties,
strong paracompactness, the three algebraic properties and the fixed-point
property hold, and there is no countable dispersion set. To avoid overlap
with the preceding count, retain only spaces that are locally arc connected
or have no cut point. Indeed the preceding spaces with the fixed-point
property all have a cut point and fail local arc connectedness.

Use three modifications of the ordinary cube $[0,1]^3$. Keep the ordinary
open sets subject to a restriction at the origin. An open set containing
the origin may omit only a subset of finitely many axis-parallel lines
together with a countable set. This is the plain version. In the restricted
version require in addition that the omission be countable in some
ordinary neighbourhood of the opposite corner. In the double version
impose the plain rule at both opposite corners.

Each modification has the same convergent sequences as the ordinary
cube. A subsequence staying away from a proposed limit has a further
subsequence converging in the ordinary cube to a different point.
Its range together with that point is a closed countable omission.
Thus the $\alpha_1$ condition is unchanged. Maps into the cube from metric
spaces are continuous for the modified topology exactly when ordinarily
continuous. In particular singular simplices and loops are unchanged,
and every self-map continuous in the modified topology is ordinarily
continuous, so Brouwer's theorem applies. The complement of the exceptional
points is open, dense and locally compact, giving Baireness and a countable
$\pi$-base. There are at most $\mathfrak c$ ordinary open sets. Compactness
and connectedness after puncturing follow by coarsening. The ordinary
part is countable-dimensional and finitely many singletons cover the rest.
A countable set misses an entire line segment in the cube.

*The obstruction to local contraction.* In a neighbourhood of the
origin choose a small ordinary open box in the interior above height
$1/2$. Consider a homotopy starting with the inclusion. Fix a time $t$ such that the origin
stays below height $1/2$ on $[0,t]$. Take either horizontal coordinate
line through a point of the box. This line is closed in the modified topology. By
compactness of the elapsed time interval, some neighbourhood of the
origin avoids the line throughout $[0,t]$. Thus the set of points
mapped to the line at any time in $[0,t]$ lies in an ordinarily closed omission of the
kind specified above.

The point must stay on its line. Otherwise there is a smaller box about
it mapped off the line at the chosen time. Slice this box transversely
to the line, avoiding the finitely many parallel planes where the
omission can have uncountable trace. In the slice take a small closed
disc centred on the line whose boundary misses the countable trace.
Evaluate the homotopy on this disc at a continuously varying time,
zero on the boundary and the chosen time on the closed trace. Project
back to the transverse plane. This ordinary continuous map fixes the
boundary, so it hits the centre by the no-retraction theorem. The point
giving this hit lies in the trace, where the chosen time was used, a
contradiction.

Applying this to both horizontal directions fixes the entire box. The
origin itself must stay fixed since every neighbourhood of it meets the
box, whereas any other point below height $1/2$ has a neighbourhood
missing the box. By continuity the origin can never reach height $1/2$.
The inclusion cannot be contracted.

*Distinguishing the corners.* Axis-parallel polygonal paths give local
arc connectedness. In an ordinary open neighbourhood of an exceptional
point with the allowed omissions, first move each endpoint inside a small
box to a point with all coordinates outside the countable set of coordinates
defining the omissions. Change coordinates one at a time between these
points. The resulting path avoids the omissions since two coordinates
remain outside that set. Remove loops to obtain a simple polygonal arc.
Its subspace topology is unchanged, since closed parts of the arc missing
an exceptional point are allowed omissions there. In the restricted case
first shrink the neighbourhood of the origin to omit the opposite corner.
Away from the exceptional points ordinary open boxes suffice. This also
gives global arcs in the plain and double versions. In the restricted
version suppose an arc runs from the origin to the opposite corner.
Every neighbourhood of the origin meets its final half, since only
countably many points may be omitted near the opposite corner. This
contradicts embeddedness.

With just one exceptional corner, a cover member containing it is a
countable union of closed sets by ordinary metric exhaustion, adjoining
the corner to each closed set. On the complement use an ordinary finite
closed refinement, whose members are allowed omissions. For each closed
piece keep one cover member containing it and delete that piece from the
others. This gives subparacompactness. In the double cube cover by the
complements of the two corners. In each refining cover choose one set at
each corner. The two sets are distinct. Any countable sequence of these
pairs has a common point on the main diagonal since each misses only
countably many diagonal points. This precludes subparacompactness.

Thus the plain cube is subparacompact and arc connected. The restricted
cube loses arc connectedness and the double cube loses subparacompactness.
This gives three choices. Joining two such cubes gives a cut point and allows both
properties to vary independently, by choosing the double version at
one end and the restricted version at the other whenever the respective
property is to fail. Optionally join the
[finite-support cube with a vertex](finite-support-vertex-fixed-point.md)
to lose Baireness, giving $2^3=8$ more choices. Taking the
product of these joins with the Sierpiński space removes the cut point
and both arc properties, retaining the two independent choices of
Baireness and subparacompactness. In these products every self-map
projects constantly on each vertical pair since the base is $T_1$.
A fixed point of the induced base map gives an invariant pair, on which
there is a fixed point. Deleting any point leaves one connected horizontal
layer intact and meeting every remaining fibre. Thus the corners give $3+8+4=15$.

Finally, write $T$ for the finite-support cube with its added vertex $v$.
Take a square with a side $J$. Both the square and the space obtained
by attaching $J\times T$ along $J\times\{v\}$ are semilocally contractible. The first is Baire and the second has a nonempty meagre
open subspace. Projection to the square is constant on each attached
fibre after any self-map, since every map from $T$ to a Hausdorff space is constant. Restrict to the square and apply Brouwer
to find an invariant fibre, which has the fixed-point property.
Both spaces are subparacompact, arc connected and locally arc
connected, without cut points. For each keep the space, attach a single
interval at one point to create a cut point, or take the product with
the Sierpiński space to lose both arc properties without creating a cut
point. These six combinations are separated from the corner examples by
semilocal contractibility. The total is $3\,072+15+6=3\,093$. $\blacksquare$
