---
name: 'At least 34,959 combinations of sixteen properties including countable dispersion'
kind: general
status: lean
lean: TopologyByExample.Pilot.Supplement.slice_card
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

At least $34\,959$ distinct combinations of truth values occur among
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

Write $D$ for the dispersion property, $l,A$ for local and global arc
connectedness, $m$ for semilocal contractibility, $F$ for the fixed-point
property and $C$ for the cut point property. Write $s,c$ for strong
paracompactness and subparacompactness, and $g,t,h$ for finite generation,
torsion-freeness and vanishing first homology respectively.

**Without countable dispersion.** We realise every assignment with
$D$ false satisfying
$$
l\land m\land F\implies A.
$$
There are $15\cdot 2^{11}=30\,720$ such assignments. This implication
only specifies the range of the construction.

Start with connected $T_1$ spaces with a marked $G_\delta$ point.
Require an open neighbourhood contracting to the marked point while
fixing it, and connected complements of all other singletons. Identify
the marked points of finitely many such spaces. The result again has
these features. In particular the marked point is the only possible
cut point. The last step will remove this possible cut.

The properties other than $C$ combine by conjunction in this wedge.
For the topology use the closed summands and the
[wedge laws](wedge-arc-connected.md), including the
[local arc law](wedge-locally-arc-connected.md). For fixed points,
if the common point moves into a summand then a fixed point of the
projected map there is off the common point and hence genuine.
Conversely each summand is a retract. For two summands enlarge each
by the contracting neighbourhood in the other. These open sets retract
by deformation onto their respective summands, with contractible
intersection. Mayer–Vietoris gives the direct sum in positive degrees
and a quotient of the direct sum in degree zero. Retractions give
necessity. Van Kampen gives the free product at the marked point.
A cyclically reduced word of length at least two has powers of unbounded
length, so torsion-freeness passes to the free product. The same argument
works for [joining two spaces by an interval](bridge-fixed-point.md)
using overlapping open collars. For an interval join, loops based outside
the path component of the interval stay in one end.

Here are the pointed pieces. Use a square in place of any optional
piece that is omitted. The square already prevents a countable dispersion
set, since a countable deletion leaves a whole horizontal interval.

* To choose $(t,h)$ take the product with an interval of an interval,
  the [real projective plane](../spaces/real-projective-plane/index.md),
  the [five-sheet presentation complex](../spaces/five-sheet-presentation/index.md)
  or the complex obtained by gluing the Klein bottle along its infinite
  homology generator to the Higman complex. Both signs hold for the
  interval and both fail for the projective plane. The five-sheet complex
  is acyclic with torsion in its fundamental group. In the last example
  the amalgamation leaves a torsion-free group and first homology of
  order two. The four compact CW complexes are rationally acyclic.
  The products have the same homotopy types, so Lefschetz gives $F$.
  Thickening removes cut points and the interior of a top-dimensional
  cell supplies the marked point.
* To lose $g$ add a countable bouquet of copies of the prism over
  the suspension of the projective plane. Give the root the same
  neighbourhood in every copy, using all such uniform choices as a base.
  Simultaneous pointed contraction gives a contractible neighbourhood.
  Enlarge each copy by this neighbourhood. A loop lies in a finite union
  of these open sets, which is simply connected by van Kampen.
  Projecting onto individual copies separates their order-two classes
  in degree two. These classes generate a strictly increasing sequence
  of subgroups, impossible in a finitely generated abelian group.
  If the root moves, projection onto the target copy gives a genuine
  fixed point as before.
* Use the cylinders on the [countable weak star](../spaces/countable-star/index.md)
  and the compact star consisting of the coordinate axes in $[0,1]^{\mathbb R}$
  to lose $\alpha_1$ and countable $\pi$-weight respectively. In the second
  case the punctured arms are disjoint and open. Mark an arm tip at
  height zero in this cylinder. Each finite star is a
  retract of a finite cube, by replacing each coordinate by the positive
  part of its excess over the sum of the others. For the weak star the
  image of the central interval meets only finitely many punctured arms.
  Collapse all other arms and apply Brouwer to the finite star cylinder.
  A fixed point on the central interval is genuine by the choice of arms.
  For the compact star, Brouwer gives simultaneous equality in the interval
  coordinate and any finite list of arm coordinates. Compactness gives
  equality in every coordinate.
* The [finite-support cube with a vertex](finite-support-vertex-fixed-point.md)
  loses Baireness. Mark the extra vertex, which stays fixed throughout
  the contraction. The plane loses $F$ by translation.
* To lose $m$ use the plain corner cube if $A$ is wanted and the
  restricted one otherwise. See the
  [corner constructions](dispersion-elementary-profiles.md) for the
  obstruction to a local contraction and the distinction between the
  two arc properties. Mark the corner opposite the origin.

**Replacing the common point.** Replace it by a nontrivial contractible
$T_1$ space. Keep the open sets away from that point. A neighbourhood
of a point of the inserted fibre contains a neighbourhood there together
with a whole punctured neighbourhood of the old point. Every choice of
representative gives a continuous section of the projection. Each section
is dense, and deleting a point of the fibre still leaves an intact
connected section. For deletions outside the fibre use the same argument
over the punctured base. Thus there is no cut point. A $G_\delta$ point
in the fibre is again $G_\delta$ in the new space, so we can repeat this.

A contraction within the fibre extends by the identity, giving a homotopy
equivalence with the base. Local null homotopies transfer by first
contracting the fibre and then using a section. For a self-map, if no
fibre maps into itself, select in every fibre a point whose image leaves
it. Composing this section with the map and then the projection gives
a fixed-point-free map of the base. Hence $F$ passes from base and fibre
to the new space. It passes back to the base by retraction.

The open complement of the fibre is dense, so Baireness and countable
$\pi$-weight are unchanged. For $\alpha_1$ separate the terms in the
fibre from those projecting off the site. Amalgamate the former in the
fibre and the latter in the base. Countable dimension and the weight
bound also combine by conjunction, using the two subspaces for dimension
and extending basic open sets in the fibre by basic punctured
neighbourhoods for weight. An arc meeting the fibre twice must stay in
it. Otherwise a boundary point of the trace in the arc is approached
from outside the fibre, and the approaching points converge to every
point in that trace, contrary to Hausdorffness of the arc. The remaining
arcs lie in sections. Lifting arcs by sections and using arcs within
the fibre now gives the conjunction law for both arc signs, using basic
neighbourhoods for the local version.

For $s$, a closed projection with compact fibres lifts star-finite
refinements by first covering each fibre by finitely many cover members.
Conversely a noncompact inserted fibre gives a cover with no star-finite
refinement. Extend a cover without a finite subcover by punctured
neighbourhoods and add the exterior. All refining sets meeting the
fibre meet one another since the site is nonisolated. For $c$, the
exterior is a countable union of closed pieces homeomorphic to closed
subsets of the base, since the site is $G_\delta$. Use the refinement
sequences on these pieces and on the closed fibre, extending open sets
and adding the complement of the piece in question. Conversely use
the closed fibre and the retraction to a section.

Use an interval as the neutral insertion. Instead we can insert the
Hilbert cube to lose countable dimension, a comb to lose $l$, a compact
star with $2^{\mathfrak c}$ arms, marked at a tip, to lose the weight bound, or the uniform
countable bouquet of intervals to lose $s$. The latter is noncompact
because its tips form an infinite closed discrete set. For failure of
$c$ use the cone on the double corner cube. Its top is a closed copy of
that cube. Every map from the cube to an interval is constant, so a
self-map induces a map of heights. A fixed height gives a fixed point
by the fixed-point property of the slice.

When $m$ holds and $A,F$ both fail, insert also an interval with a
doubled endpoint. It contracts by moving the two origins together along
the common segment. They have no joining arc, although neighbourhoods
using just one origin give local arcs. We may append an interval for $C$.
The remaining case has $m,F$ true and both arc signs false. First build
with both arc signs true. For $C$ join to the Sierpiński space by an
interval. Otherwise take the product with the Sierpiński space. The
vertical pair cannot lie on an embedded arc, and every neighbourhood
of its bottom point contains both points. To see $F$ for a map
$f$ on the product, put $p(x)=f_2(x,1)$ with $1$ the open point.
Monotonicity gives $f_2(x,p(x))=p(x)$. A fixed point of the continuous
map $x\mapsto f_1(x,p(x))$ suffices.

**With countable dispersion and neither arc property.** First impose
$$
(\neg t\implies\neg c)\land
(\neg h\implies\neg c\lor\neg F)\land
(\neg C\implies\neg F)
$$
and
$$
\neg g\implies\neg m\lor
(\neg F\land(\neg C\lor\neg c\lor\neg h)).
$$
Use interval joins with the Sierpiński space and the
[earlier independent choices](dispersion-elementary-profiles.md)
for $\alpha_1$, Baireness, countable dimension, countable $\pi$-weight
and the weight bound. A real line loses $F$, and two minima below a common maximum
with the upper set topology lose $c$. To vary $s$ independently, replace zero in the interval
by the uniform countable bouquet of intervals. Delete a countable dense
set of positive coordinates in the base and similarly in each arm.
Every remaining connected set projects to a point in the base. In the
fibre the projections to each arm likewise force a single point.

Use the following further choices, combining their failures by interval
joins. All leave the six independent choices unchanged.

* To lose $t$ give the [77-point order $P$](../spaces/poincare-homology-sphere-minus-open-ball/index.md)
  the upper set topology. It is acyclic and its fundamental group is
  binary icosahedral. Its rational acyclicity gives $F$ by the finite
  Lefschetz theorem. To lose $h$ while retaining $F$ use the
  [disc face space](../spaces/disc-face-space/index.md), whose
  fundamental group is infinite cyclic. These two finite spaces fail $c$.
  Neither has a least point, which would imply contractibility.
  Connectedness forces two minima with a common upper bound, since
  otherwise the principal opens of the minima would partition the space.
  Cover by the complements of those two minima. Every open refinement
  covers their common upper bound at least twice. When $F$ may
  fail we can instead use the ordinary circle for failure of $h$.
* To lose $m$ use the closed sine curve. A shrinking bouquet of copies
  with the common point on their limit segments also loses $g$.
  A map moving the root has a fixed point by projection onto the target
  copy. A countable union of the dispersion sets together with the root
  suffices. The vertical star and the separate graphs are the path
  components, each contractible. Thus degree zero has infinite rank.
* If $m$ is required and $g$ is to fail in a join, we can use the
  double suspension of a countably infinite antichain when $c$ fails.
  Add two incomparable points below every old point at each stage,
  using the upper set topology. The two open caps contract and intersect
  in the old space. This shifts reduced homology twice and gives simple
  connectivity at the second stage. Swapping both pairs and shifting
  the antichain has no fixed point. In every open refinement of the
  cover by the last two caps the sets covering the two new minima must
  be distinct, and both contain the antichain. When $h$ fails instead,
  use the uniform countable bouquet of circles. Collapsing a common
  small collar of their meeting point gives a homotopy equivalence with
  the CW bouquet, so the fundamental group is free and first homology
  has infinite rank.
* To lose $C$ add a disjoint point, or countably many isolated points
  if $g$ should also fail. This loses $F$.

For $c$ true and false respectively there are $18$ and $44$ choices
of $(g,m,t,h,F,C)$ by the displayed conditions. With the six independent
signs this gives $64(18+44)=3\,968$.

**Further cases with countable dispersion.** For a compact description
of the remaining count write $a,b,p,w$ for $\alpha_1$, Baireness,
countable $\pi$-weight and the weight bound.

* Retain $C$, countable dimension, $p,c,t$ and at least one arc
  property. Use all choices satisfying
  $F\implies A\land h\land(l\implies b)$,
  $h\implies g$, $g\implies m$ and
  $\neg w\implies\neg s\land\neg A$.
  There are $48,36,40$ assignments for local arcs alone, both signs
  and global arcs alone respectively. For instance with global arcs
  alone the chain $F\implies h\implies g\implies m$ gives five
  choices, with $a,b,s$ free. Use the weak star, the real line, the
  comb and the interval with a metric star as above. The circle,
  circle bouquet and [Hawaiian earring](../spaces/hawaiian-earring/index.md)
  give successively the three cases with $h$ false. The earring has
  essential loops in every neighbourhood of the common point and the
  circle retractions detect independent homology classes. Its fundamental
  groups are [torsion-free by countable dispersion](locally-hausdorff-dispersion-torsion-free.md).
  For $A$
  false use the doubled endpoint or, to lose $w$, more than continuum
  many origins. To lose Baireness use the meagre metric tree formed
  by the finite-support points of the [rigid dendrite](../spaces/rigid-dendrite/index.md)
  with countably many nowhere dense edges, or, when $F$ is required, the uniform cone on
  the rationals. Its open positive cylinder fails Baireness and local
  path connectedness. The uniform cone over a totally path disconnected
  space has the [fixed-point property](uniform-cone-fixed-point-property.md).
* Drop $A,F,C$ in locally arc connected sums, keeping countable
  dimension and $c,t$. Take the $108$ assignments with
  $g\implies p$, $\neg m\implies\neg g\land\neg h$ and
  $p\land s\implies w$. Use the preceding joins, with finite
  generation sign set to $m$, and add a discrete summand of size
  $1,\aleph_0,\mathfrak c$ or $2^{\mathfrak c}$ to set $g,p,w$.
  If $p$ holds but $w$ fails, use the many origins in the join.
  Here $a,b$ are free and there are $27$ choices of the other six signs.
* Finally drop $C$. The empty space, a point and the circle give
  three cases with both arc signs true. For $F$ true and both arc
  signs false take open extensions of connected joins having $F$, with $a,b,p,w$
  and countable dimension free, giving $32$ cases. The new point
  contracts the extension and the open copy preserves these five
  choices. The closed extensions of the interval and the line lose
  $c$ and differ in $s$. For either kind of extension, moving the added
  point forces the image into the old space by specialization. In an
  open extension use the fixed-point property of the old space. In a
  closed extension the old space is $T_1$, forcing the map to be constant.
  Deleting the added point leaves the connected original space, and all
  other deletions retain the extremal point.
  The [free ultrafilter space](../spaces/free-ultrafilter-topology/fixed-point-property.md)
  and the [square of the one-point compactification of the rationals](../spaces/opc-rationals-square/fixed-point-property.md)
  have $F$. In these countably infinite $T_1$ spaces every path is
  constant, so $H_0$ has infinite rank. The square is compact. In the
  noncompact ultrafilter space all nonempty opens intersect, so every
  star-finite open cover would be finite. This gives
  $3+32+2+2=39$ further cases.

These groups are disjoint by the dispersion, arc, cut and fixed-point
signs, with $g,c$ separating the last three kinds of examples.
The total is $30\,720+3\,968+124+108+39=34\,959$. $\blacksquare$
