# Inclusions used in the experiment

This is a guide to the evidence in the [inventory](../../src/topology_by_example/subspaces/examples.py).
A pair of properties may have many witnesses. The report prints one, together with
the construction or query rule that supplies it. The report uses `X` and `Y` as
placeholders for constructed spaces without inventory names. They have only the
signs stated for that construction and their consequences.

The reusable [embedding theorems](../../lean/TopologyByExample/Theorems/Subspaces)
belong to the main library. The additional [examples](../../lean/TopologyByExample/Wip/Subspaces)
are built through [SubspaceExperiment](../../lean/TopologyByExample/Wip/SubspaceExperiment.lean).
Names of modules below refer to these directories. An informal identification
of a named model or a composition of verified constructions remains a mathematical
argument. No theorem in Lean asserts correctness of the list or the resulting count.

## Elementary placements

Always include the identity and the empty image. Use any point in a nonempty
space. Failure of $T_0$ gives an indistinguishable pair, and failure of $T_1$ in a
$T_0$ space gives two strictly comparable points in the specialization order,
hence a Sierpiński subspace. In the latter space the open singleton is dense and
the closed singleton nowhere dense. No point is both open and closed.

[Extensions](../../lean/TopologyByExample/Wip/Subspaces/Extensions.lean) supplies
the following templates.

* A nonisolated point gives a nonopen singleton and a proper dense complement.
  The latter is open in a $T_1$ space. Failure of the $T_D$ axiom gives a
  singleton which is not locally closed. Every infinite Hausdorff space contains
  a discrete sequence. Dropping its first point makes the inclusion proper.
* The old space is open in its open extension, obtained by adding a point whose
  only open neighbourhood is the whole extension. This extension is compact and
  ultraconnected and the old space is dense when nonempty. In the closed extension
  an open dense singleton is added, leaving a closed nowhere dense copy.
* The slice through a point $p$ in the second factor of $Y\times Z$ embeds $Y$.
  For nonempty $Y$ it has the open, closed and dense signs of $\{p\}$. A nonisolated
  $T_D$ point gives a nowhere dense slice. The indiscrete pair gives a dense
  nonopen slice. Taking the open dense singleton of the closed extension of the
  discrete naturals gives a proper open dense slice with noncompact closure.
  Indeed the second factor contains the closed noncompact naturals and is a
  continuous image of the product. Isolated and nonisolated slices are kept separate.
* In a product with nonisolated points $p,q$ in its two factors, omit both
  coordinate slices through them except for $(p,q)$. The resulting set is dense
  but has a nonopen singleton as its trace on a slice. This applies to the
  Fortissimo square. In $[0,\omega^2]$ delete the nonzero limit ordinals strictly
  below $\omega^2$. Successors give density and the omitted points accumulate at
  the retained last point.

## Powers, extensions and sums

In [Cubes](../../lean/TopologyByExample/Wip/Subspaces/Cubes.lean), evaluation on opens
embeds a $T_0$ space in a Sierpiński power, evaluation on clopens embeds a
zero-dimensional $T_0$ space in a Boolean cube, and evaluation on continuous
unit-interval functions embeds a Tychonoff space in a cube of intervals. One
can also use a real power. Add countably infinitely many coordinates fixed at a
closed point, using False for Sierpiński space. The containing slice is closed
and has empty interior because basic open sets test only finitely many coordinates.
Thus the embedding is proper and nowhere dense, even with empty source.

The finite-coordinate basic opens in Sierpiński powers are principal upper sets,
giving the B-space condition. The all-true and all-false points are generic and
focal respectively. The other signs use spectrality of these powers and the lattice
fixed point theorem. Boolean cubes are zero-dimensional dyadic groups. Interval
powers are dyadic by taking products of the maps from Boolean cubes onto the
interval. Interval and real powers are contractible and locally path connected,
and real powers are realcompact topological vector spaces. These conclusions
refer to the particular padded powers.

For a *fixed* universal space use its actual query hypotheses. Second countability
gives the countable versions of the three evaluation constructions, and the two
fixed larger Boolean cubes use the indicated weight bounds. A space with at most
continuum many points has weight at most $2^{\mathfrak c}$. The real-line rule
requires the property of embeddability in the line. The replay uses no unproved
cardinal comparison.

For a $T_1$ source, take the uniform cone and then attach a line at every point.
The two closed embeddings in [Cuts](../../lean/TopologyByExample/Theorems/Subspaces/Cuts.lean)
give a closed copy in a cut-point space. For nonempty $T_1$ sources there are
three other choices.

* Use the slice at zero in $Y\times\mathbb R$ followed by the tip embedding in
  [RigidStarTree.block](../../lean/TopologyByExample/Theorems/RigidStarTree.lean)
  for a rigid hyperconnected $T_1$ ambient.
* Use `RigidStarTree.extension` for a uniquely homogeneous $T_1$ ambient.
* [Leaves](../../lean/TopologyByExample/Wip/Subspaces/Leaves.lean) puts a private
  convergent sequence of isolated points over each original point. The base is
  closed and nowhere dense. The extension is semiregular and $T_1$.

[Rationals](../../lean/TopologyByExample/Wip/Subspaces/Rationals.lean) uses the
classification of countable metrizable spaces without isolated points. From
a nonempty separable metrizable space without isolated points choose a countable
dense set omitting one point. This is a proper dense copy of the rationals.
Another copy in the Cantor set is nowhere dense in the line with compact closure.
It cannot be locally closed, since local compactness would follow. The ordinary
rational embedding in the line is dense with noncompact closure.

Take that last embedding in the real summand of a sum $Z+\mathbb R$ with
$Z$ nonempty. Its closure is exactly the real summand. It fails local closedness,
density, nowhere density and compact closure. A failure of connectedness of
quasicomponents, cozero complementation or torsion-freeness of homology on $Z$
persists in the sum, by restriction to a clopen summand. The same observation
applies to coherence, quasi-sobriety and well-filteredness using the Alexandroff
duplicate of the cofinite naturals, and to connectedness of quasicomponents
using modified Fort space. The sum of a Dowker space with any normal Hausdorff
space is Dowker, since countable paracompactness would restrict to the closed
Dowker summand. In particular one can put the padded interval cube beside a
Dowker space and keep the original nowhere dense embedding in the cube.

## Named subspaces

The [query records](../../src/topology_by_example/query_relations.py) give the
precise map declarations for concrete embeddings. Some useful placements and
the additional elementary identifications are as follows.

* The natural numbers are closed discrete in the line, while the reciprocals
  in the unit interval omit their only limit point. Each image is nowhere dense.
  The unit interval in the line is closed with nonempty interior, the open
  interval gives a proper open dense copy of the line, and the irrationals
  give a dense nonopen copy of Baire space. The middle-thirds Cantor set is
  closed nowhere dense both in the interval and in the line.
* The two origins together with the positive reciprocals in the line with
  two origins form a closed nowhere dense sequence with two limits. In the
  initial-interval topology with finite deletions on $\omega_1$, the segment
  $[0,\omega]$ is an open copy of the one-point compactification of the
  discrete naturals. The naturals meet every basic nonempty open set, so the
  segment is dense and proper. The cofinite naturals in the cofinite reals
  form a dense nonopen copy.
* The boundary in the Niemytzki plane and the antidiagonal in the Sorgenfrey
  plane are closed discrete copies of the reals with empty interior. The double
  arrow contains the Sorgenfrey line densely via the upper points over the
  interior, using an increasing homeomorphism of the ordinary line with the
  open interval. The trace on this copy gives precisely the half-open intervals.
  Each of its neighbourhoods in the double arrow meets the other copy.
* Deleting the corner of the Tychonoff plank or the last point of the closed
  first uncountable ordinal gives a proper open dense subspace. The isolated
  ordinals below $\omega_1$ together with its last point give a dense copy
  of the Fortissimo space of size $\aleph_1$. Every countable set below
  $\omega_1$ is bounded, so the neighbourhoods at the last point omit exactly
  the permitted countable sets on that trace. The missing limit ordinals
  are unbounded. Using only isolated points below the initial ordinal of the
  continuum gives an open dense discrete copy of the reals in its compactification.
* Nested rectangles are closed in the plane. Their sides use only countably
  many abscissae or ordinates. The product of the complements of these two
  countable sets is dense and misses the rectangles. Copies in the open square
  and the product of two punctured circles are thus locally closed and nowhere
  dense in the square and torus. The Hawaiian earring is compact in the plane
  since its circles shrink to their common point.

## The two Arens spaces

[Arens](../../lean/TopologyByExample/Theorems/Subspaces/Arens.lean) deletes the
column limits while keeping the apex. The remaining isolated points can be
reindexed to take account of the distinguished point in the Arens–Fort model.
The neighbourhood test at the apex asks for tails in cofinitely many columns.
Every such trace extends to an open set by adjoining just the limits of columns
where it contains a tail. All isolated points remain, giving density. The apex
has no ambient neighbourhood in the trace.

[CWArens](../../lean/TopologyByExample/Wip/Subspaces/CWArens.lean) places the
whole Arens space as a closed nowhere dense subspace of the unit interval times
a countable CW star. Send the apex to the centre at height zero, the limit
of column $m$ to the centre at height $1/(m+1)$, and its terms to points at
that height along spoke $m$ with parameters $1/(n+1)$. Each column converges
and the limits converge to the apex. A compact subset of the cylinder meets
only finitely many spokes off the centre. Its preimage therefore lies in a
compact part of Arens space consisting of finitely many convergent columns
and the sequence of column limits with the apex. This gives closedness on
each closed cell and hence globally. The set of heights has empty interior.
The image meets every open spoke and so is noncompact. The Arens–Fort image
has this whole set as closure and fails to be open there.

In the one-point compactification of Arens space delete the column limits
again, keeping infinity. The same density and nonopenness apply. Map the
apex to infinity and fix the other points. The complement of an infinity
neighbourhood lies in a compact part of Arens space, so all grid points in
sufficiently late columns map into that neighbourhood. This proves continuity
at the apex. Its complement is an open retract which fails to be closed.
See [Retract](../../lean/TopologyByExample/Wip/Subspaces/Retract.lean).

## Covering properties in Eberlein compacta

The [deleted Fort plank](../../lean/TopologyByExample/Wip/Subspaces/Fort.lean)
comes from the one-point compactifications of the discrete naturals and
discrete reals. Delete the corner $(\infty,\infty)$. The remaining two
edges are closed discrete, one countable. Any open neighbourhood of
$(n,\infty)$ misses just finitely many entries of its row. Choose a real
column $a$ outside the union of these exceptions for all $n$. Every
neighbourhood of $(\infty,a)$ meets all sufficiently late row neighbourhoods.
Thus the two edges cannot be separated by disjoint open sets, nor can the
countable edge have a locally finite open expansion. This proves failure of
pseudonormality, collectionwise Hausdorffness and countable paracompactness.
The uncountable edge is a closed discrete copy of the discrete reals. The
existing Fort plank argument supplies failure of realcompactness.

The deleted plank is metacompact. Refine a given open cover at each point
by a neighbourhood fixing all its finite coordinates. A point can lie in
at most four of these new sets, since a centre matching it in every finite
coordinate of the centre has at most two choices in each coordinate.

A stronger obstruction uses a [punctured power](../../lean/TopologyByExample/Wip/Subspaces/FortPower.lean).
Let $A$ be discrete of size $2^{\mathfrak c}$ and take the countable power
of its one-point compactification. This is Eberlein compact. Remove the
constant infinity sequence. The resulting open dense subspace has decreasing
closed sets $F_n$ where the first $n$ coordinates are infinity, with empty
intersection. Let $G_n$ be any open supersets. The point with sole finite
entry $a$ at position $n$ belongs to $G_n$. Its basic neighbourhood forbids
only finitely many values altogether at the other positions. For fixed $a$,
collect the forbidden values over all $n$ into a countable set $H(a)$.

Hajnal's free set theorem at the regular cardinal $\mathfrak c^+$ gives
distinct $a_n$ with $a_m$ outside $H(a_n)$ whenever $m\ne n$. The sequence
$(a_n)$ lies in every $G_n$. Thus countable metacompactness fails. The
argument used only the points supported at $n$. Taking just the two closed
sets supported at 0 and 1, and the whole space at later stages, also proves
failure of normality. In particular this construction falls short of a
Dowker subspace. No inference from a countable union of point-finite
families to a point-finite refinement is used.

There is also a [proof for every uncountable discrete alphabet](../../lean/TopologyByExample/Theorems/Subspaces/FullTails.lean).
Both failures persist in any subspace omitting the constant infinity
sequence and containing all sequences with a finite initial string of
infinities followed entirely by letters. For the covering assertion,
intersect the first $n+1$ ambient open expansions and test the result at
each tail constant from position $n$ on. For each possible constant $a$,
finitely many forbidden letters $L_n(a)$ suffice on the first $n$
coordinates. Restrict to uncountably many $a$ giving the same finite size
and take a largest set $R_n$ included in uncountably many of these lists.
Among lists containing $R_n$, each additional letter occurs for only
countably many choices of $a$. Discard the countable union of the $R_n$
from the alphabet. Any finite word on the remaining letters now extends
into any prescribed expansion, by taking $n$ large and choosing an allowed
constant tail. The expansions are dense open on the power of the remaining
discrete alphabet, so Baire's theorem gives a point in all of them.
The [separate normality argument](dowker.md#tails-in-a-countable-power)
uses only finite prefixes.

## Stonean ambient spaces

**Dowker subspaces.** Dow and van Mill, [An extremally disconnected Dowker
space](https://staff.fnwi.uva.nl/j.vanmill/papers/papers1982/ED.pdf),
*Proceedings of the American Mathematical Society* **86** (1982), 669–672,
give the relevant embedding argument in §2 and apply it to Rudin's space
in §3. Their P-space hypothesis matters. They place the Stone–Čech
compactification of the Tychonoff P-space in the remainder of a discrete
space and adjoin the principal points to the copy of Rudin's space.

The existing [construction by Lucas Wiman](../../lean/TopologyByExample/Spaces/DowVanMillEDDowker/Main.lean)
uses projectivity of a Stone space in place of Efimov's theorem.
[Dowker](../../lean/TopologyByExample/Theorems/Subspaces/Dowker.lean) checks
that for every regular Hausdorff P-space the map is an embedding. The
clopen basis gives the inducing condition and its image misses the dense
open set of principal points, so is nowhere dense. In the intermediate
space the image is closed as well. In particular `rudin_in_dowVanMill`
gives the named inclusion. The full ultrafilter space already gives a
Stonean compactum containing a Dowker space.

There is also a dense example. For a Tychonoff extremally disconnected
space $D$, take its Stone–Čech compactification. For an open set $U$ of
that compactification, the closure in $D$ of its trace is clopen. Extend
the characteristic function of that clopen set to the compactification.
The corresponding clopen fibre is the closure of its trace by density,
so equals the closure of $U$. This proves extremal disconnectedness of
the compactification. Apply `dense_stonean` to the extremally disconnected
Dowker space just described.

**Ultrafilter placements.** The principal ultrafilters give the open dense
discrete copy in each Stone–Čech compactification of an infinite discrete
space. In $\beta\mathbb N$ one may instead pick an ultrafilter along the
successive finite prefixes of each binary sequence. These points form a
discrete copy of the discrete reals since distinct branches meet only
finitely often. They are free, giving a nowhere dense image. Adjoining
one prescribed free ultrafilter to the principal points gives a dense
copy of the single-ultrafilter space. It cannot be open since it fails
weak local compactness. Separately, view a free ultrafilter as a family
of supports in Cantor space. Every finite prescription extends both by
ones and by zeros, giving density of the family and its complement.
See [Ultrafilters](../../lean/TopologyByExample/Theorems/Subspaces/Ultrafilters.lean).

**The remainder.** The free ultrafilters form a closed nowhere dense subspace.
Split the naturals into infinitely many infinite columns. The union $U$ of
their clopens in the remainder is cozero. If its closure were open it would
be the clopen given by some set $A$ of naturals. Each column would lie in
$A$ modulo a finite set. Pick a point of $A$ in each column. This graph
determines a nonempty relatively open part of the closure missing $U$.
So basic disconnectedness fails. For this F-space, cozero complementation
would imply basic disconnectedness. See [Remainder](../../lean/TopologyByExample/Theorems/Subspaces/Remainder.lean).

**A dense grid.** Use all principal points of the grid of pairs $(n,k)$,
the limits $a_n$ of the columns along a fixed free ultrafilter in $k$, and
all limits $b_f$ of graphs $k=f(n)$ along the same ultrafilter in $n$.
The two sets of limits are disjoint and relatively closed. The projection
onto $n$ detects the graph limits. The clopen given by a graph misses all
column limits. A neighbourhood of the column limits contains principal
points $(n,f(n))$ for a suitable choice of $f$. Their limit $b_f$ prevents
separation of the two closed sets. Thus [Grid](../../lean/TopologyByExample/Wip/Subspaces/Grid.lean)
gives a failure of pseudonormality. The image is nonopen since over each
$n$ it retains only one free ultrafilter, and the remainder has no isolated
points.

**Failure of the F-space condition.** Take a copy of the preceding disjoint
closed sets in each of countably many disjoint clopen copies of
$\beta\mathbb N$. Within each copy the two ambient closures must meet, by
normality and the failure of separation in the grid. The intersection of
the closures of the two unions is compact and meets each block, so has a
point outside the union of the blocks. Retain the exterior and just the
two sets in each block. Each of those sets is clopen in this subspace.
The two countable unions are disjoint cozero sets whose closures share
the exterior point. See [FSpace](../../lean/TopologyByExample/Wip/Subspaces/FSpace.lean).

**Inversion in the homeomorphism group.** In [Shifts](../../lean/TopologyByExample/Wip/Subspaces/Shifts.lean),
take all principal points and the clopen $\widehat A$ of one infinite
column. Fix a free ultrafilter $p$ in that column and $q$ in another.
For shrinking basic neighbourhoods of $p$ and $q$ inside their columns,
choose a sequence of distinct naturals in each. Shift along the doubly
infinite sequence running from the $q$ side to the $p$ side, fixing the
rest. The permutation changes the inverse image of $A$ by one point
and thus preserves the chosen subspace. The homeomorphisms tend to the
identity in the compact-open topology. Each compact test set is closed
in the whole compactum and misses $q$. On the $p$ side either the test
set is eventually missed or the prescribed open neighbourhood eventually
contains the entire support on that side. Yet the inverse always takes
some point of the compact open $\widehat A$ outside it.

**Strong zero-dimensionality.** The [separate construction](stonean.md)
uses a larger discrete index set. It gives a nowhere dense subspace of
a Stonean compactum whose disjoint zero sets cannot always be separated
by a clopen set.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
