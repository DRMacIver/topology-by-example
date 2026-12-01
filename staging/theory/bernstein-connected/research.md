# Bernstein's connected set and Miller's biconnected set

Current status: a specified first-category representative of the book's paired-choice
construction now has all 57 main properties proved in canonical content. Its choice rule is
explicit in the staged definition and verified to satisfy the original fresh-pair
requirements. Local integration and all publication checks passed; earlier sections
are historical.

## Verified source definitions

The second-edition book, Example 124 p.142, and pinned S000121 construct a
subset of the Euclidean plane by a paired recursion of length continuum.
The enumeration is of all nondegenerate closed connected plane subsets,
not all perfect subsets. At each stage choose two distinct new points of
the current set, avoiding both earlier coordinate ranges. The first range
is the selected space; the second range lies in its complement. No CH
assumption is used. The scanned page was checked visually.

The source connectedness argument uses the planar separation theorem that
a closed separator of the plane contains a nondegenerate closed connected
subset. This is substantial topology; it is not yet formalised here and was
not found in the pinned Mathlib. It must be proved, not assumed or replaced
by a different Bernstein-set profile. First target: exact cardinal-length
recursion and its certified hitting/avoidance properties.

## Expected subsequent claims

Density of both sides and the absence of nondegenerate compact connected
subsets are now proved below.
Connectedness requires the separator theorem. Many metric/countability
and covering columns then follow from existing general theory. Other chart
claims must be checked for the exact choice construction; source gaps are
not proofs and should not be filled by an unrelated standard Bernstein set.

## Verified compactness and path obstruction

`Wip/BernsteinPlane.lean` now proves that every closed preconnected plane
subset contained in the chosen set is subsingleton: otherwise it belongs to
the enumerated family and its complement-hitting point contradicts containment.
Compact plane subsets are closed, so the same conclusion holds for compact
preconnected subsets. The continuous plane image of any path is compact and
preconnected; its two endpoints therefore coincide. This proves total path
disconnectedness for the exact carrier, without assuming connectedness.

The endpoint build passed with warnings treated as errors (4,588 jobs).
Separate review checked the ambient closedness requirement, the nontriviality
contradiction, compactness of the path image and the endpoint coercions.
These results remain in Wip; the planar separator theorem is still needed
before integrating the space.

## Verified density and local compactness obstruction

Both the chosen subset and its complement are now proved dense in the plane.
More generally, any subset meeting every nondegenerate closed connected plane
set is dense: inside a nonempty open ball, the concentric closed ball with
half the radius is closed, connected and nondegenerate. The sphere supplies
a point distinct from its centre, so no nontriviality assumption is hidden.

The subtype inclusion is a dense embedding with dense complement. Mathlib's
compact-interior theorem therefore shows that every compact subset has empty
relative interior. Consequently no point has a compact neighbourhood, and
the actual carrier fails weak local compactness. These arguments require
neither CH nor the still-unproved connectedness of the carrier.

The endpoint build passed with warnings treated as errors (4,588 jobs).
Separate mathematical review checked the positive half-radius, closed-ball
containment and nondegeneracy, the ambient versus relative interiors, and
nonemptiness supplied by the vertical-line hitting lemma. No canonical space
or result page is added by this checkpoint.

## Verified reduction of connectedness to planar separation

`exists_closed_separator` now proves a general statement for dense subsets:
if a dense subset S is not preconnected, there is a closed set F disjoint
from S whose complement is not preconnected. An open separation U,V of S
has empty ambient intersection by density; take F to be the complement
of their union. The proof preserves nonemptiness of both separated sides.

`isTotallyDisconnected_of_closed_disjoint` proves that every closed plane
set disjoint from the chosen carrier is totally disconnected. A nontrivial
connected subset K would have a nontrivial closed connected closure still
inside that closed set, contradicting the carrier's hitting property.
Consequently `closed_totally_disconnected_separator_of_not_preconnected`
reduces a disconnection of the actual carrier to a closed totally disconnected
separator of the plane.

The endpoint build passed with warnings treated as errors (4,588 jobs).
Separate review checked the density argument, both nonempty sides of the
complement, closure containment and preservation of nontriviality. No planar
separation assertion was assumed or added as an axiom. The remaining target is:
for every closed totally disconnected F in the plane, its complement is
preconnected. Proving that target finishes the connectedness reduction; the
current lemmas alone do not prove connectedness of the carrier.

## Compact separation ingredient and rectangle route

`Wip/PlaneSeparation.lean` proves a general Urysohn refinement. In a normal
Hausdorff space, for disjoint closed sets A,B and a compact totally disconnected
set K, there is a continuous real function equal to zero on A, one on B,
and taking only zero or one on K. Indeed the compact Hausdorff subspace K is
zero-dimensional. Choose a relatively clopen C containing A intersect K and
avoiding B intersect K. The ambient closed sets A union C and B union
(K minus C) are disjoint, so Urysohn's lemma applies. The signed version
is minus one on A, one on B, and nowhere zero on K.

Both lemmas pass the endpoint build with warnings treated as errors
(3,640 jobs). Separate review checked compact-subspace instances, ambient
closedness of the clopen pieces, all four disjointness cases, and the signed
rescaling. They do not assert the planar non-separation theorem.

The next proof route is a rectangle argument, still to be formalised:

1. Given a closed separator F, choose a nontrivial open separation U,V of
   its complement. Distances to the closed complements of U,V provide a
   continuous real function whose zero set is F and whose signs differ on U,V.
2. Join a point of U to a point of V by a straight segment and thicken it to
   a sufficiently thin affine rectangle. The two end edges lie in U,V.
3. The intersection of F with the closed rectangle is compact and totally
   disconnected. Apply the proved signed separation lemma to the other two
   edges, producing a second continuous function nonzero on this intersection.
4. The two functions have opposite signs on the two pairs of opposite edges
   but no common zero. A two-dimensional intermediate value (Poincare–Miranda)
   theorem would contradict this.

No suitable rectangle theorem was found in the pinned library in the searches
performed. At that checkpoint its proof was the next target, not an assumed lemma. The library's
continuous complex logarithm on an open simply connected domain
(`Complex.exists_continuousOn_eqOn_exp_comp`, applied to the whole rectangle
subtype) and its circle covering machinery offer a possible proof route via
the boundary. The following checkpoint implements a square-root version of that
argument and the signed-distance identity; the rectangle geometry remains.

## Verified rectangle theorem and zero-set continuum

`Wip/RectangleIVT.lean` now proves the strict two-dimensional intermediate value
theorem on the closed unit square. For a continuous complex function with
negative real part on the left edge, positive real part on the right edge,
negative imaginary part on the bottom edge and positive imaginary part on the
top edge, there is a zero.

If there were no zero, the square's contractibility and local path connectedness
supply a continuous square root via Mathlib's complex covering theorem. Its
imaginary part cannot vanish on the bottom or left edge, and its real part
cannot vanish on the right or top edge. Constancy of the signs along those
edges makes both coordinate signs agree at the bottom-right and top-left
corners. The imaginary part of the original function is twice their product,
so it would have the same sign at those corners, contradicting the hypotheses.

Combining this theorem with the previous binary Urysohn lemma proves that a
continuous real function negative on the left edge and positive on the right
cannot have a totally disconnected zero set. Taking the closure of a
nontrivial connected subset gives `exists_compact_connected_zeros`: a
nondegenerate compact connected subset of the zero set.

`Wip/PlaneSeparation.lean` also now proves `exists_signed_separator` for any
metric space. For disjoint nonempty open U,V, subtract the distance to the
closed complement of V from the distance to the closed complement of U.
This is positive on U, negative on V, and zero precisely outside their union.
Nonemptiness of both closed complements is proved before using the distance
criterion, so the empty-set convention for infimum distance is harmless.

The aggregate endpoint build passed with warnings treated as errors (5,154 jobs).
Separate mathematical review checked contractibility and local path connectedness
of the square, the global continuous-root hypothesis, the four edge inequalities,
the corner-sign contradiction, compactness and nontriviality of the closure,
and the exact signed-distance zero set. No connectedness result for the Bernstein
carrier is claimed yet.

The remaining geometric step is to embed a sufficiently thin affine rectangle
between points of U and V, with its two end edges contained in those opens.
Pull back the signed separator, use the compact connected zero subset above,
and map it into the plane. Injectivity preserves nontriviality, and compactness
makes the image closed. That image lies outside the Bernstein carrier, contrary
to its proved hitting property. This embedding and the final application are
the next implementation targets.

## Verified thin rectangle and connectedness

`Wip/PlaneRectangle.lean` constructs a continuous injective image of the closed
unit square with its two vertical end edges inside any prescribed open
neighbourhoods of two distinct complex points. The affine formula is
`a + (b-a) * (s + epsilon*t*i)`. At width zero both edges collapse to their
respective endpoints. The tube lemma, applied to the compact interval, gives
an open neighbourhood of zero consisting of admissible widths; choose a
positive width there. Multiplication by the nonzero difference b-a and comparison
of real and imaginary parts prove injectivity.

Pulling back the signed separator and applying the rectangle zero-set theorem
gives a nondegenerate compact connected subset outside the union of any two
disjoint nonempty plane opens. The complex-to-real-product homeomorphism
transfers the result to the carrier's actual ambient plane.

`BernsteinPlane.isPreconnected_carrier` now applies this result to a supposed
open separation of the carrier. Density makes the ambient opens disjoint.
Their complement contains the resulting nondegenerate compact connected set,
which the carrier must meet, contradicting coverage by the two opens.
`BernsteinPlane.isConnected_carrier` adds the already proved nonemptiness.
No separation axiom or connectedness claim has been postulated.

The aggregate endpoint build passed with warnings treated as errors (5,442 jobs).
Separate mathematical review checked the compact parameter in the tube lemma,
strict positivity of the chosen width, injectivity, orientation of the signed
separator, preservation of nontriviality under the image, compact-to-closed
conversion in the plane, and the final hitting contradiction.

A fresh source-property report still has unknown predictions for biconnectedness,
dispersion points, local connectedness, complete metrizability, second category,
sigma compactness and several compactness/local compactness variants. The proved
failure of weak local compactness resolves some of these by implications, but
this is not yet a completed canonical row. The remaining values must be checked
for the precise choice construction; no unknown source cell is an open-problem
claim. In particular the previously discussed meagre specialization of the
paired choices remains unproved and has not changed the carrier.

## Staged space and generated-check checkpoint

`staging/spaces/bernstein-connected-set/` now contains the exact paired-choice
definition and six direct values: metrizability, second countability,
connectedness, total path disconnectedness, continuum cardinality and failure
of weak local compactness. Four result pages record the two hitting properties,
density of both sides and empty relative interior of every compact subset.
The plane open-separation theorem has a staged general theorem page.
`Wip/BernsteinConnectedSet.lean` supplies the nonempty and preconnected instances
and aggregates the proofs.

The current derived row settles 51 of 57 main properties without source
disagreements. The six outstanding main cells are biconnectedness, dispersion
points, local connectedness, complete metrizability, second category and sigma
compactness. They remain missing work, not recorded open mathematics.

The prose was written, then checked separately against the exact enumeration,
fresh-pair recursion, cardinality theorem, ambient versus relative topology,
compactness statements and the rectangle proof. The staging checker reports
the expected Wip location and six unsettled cells; unrelated older staging
parcels also produce their existing diagnostics. The real content generator
on a scratch copy containing only this new parcel passed, and its Lean check
compiled with warnings treated as errors (19,286 jobs). This checked all six
values, the nonempty condition, four results and the new general theorem.
Both temporary Lean check modules were removed afterwards. Canonical content
and its generated checks remain unchanged.

A useful next proof target is connectedness of the intersection with an open
convex neighbourhood: strengthen the thin rectangle lemma so that its whole
image stays in that neighbourhood, then repeat the hitting contradiction.
This route is expected to address local connectedness; further consequences
for dispersion points and biconnectedness still require their own proofs.

## Local connectedness checkpoint

The thin-rectangle theorem now keeps its image inside a prescribed open convex
set. At width zero its image is the segment joining the chosen endpoints;
convexity contains that segment, and the tube lemma on the compact square
supplies a positive width preserving both end-edge conditions and containment.
The previous unrestricted theorems remain as special cases with the whole plane.

`BernsteinPlane.isPreconnected_inter_open_convex` repeats the separation
argument inside this neighbourhood. Density makes the two relative ambient
opens disjoint, and the bounded rectangle produces a nondegenerate compact
connected set inside the neighbourhood and outside their union. Its required
intersection with the carrier contradicts separation. The subtype-ball image
identity then supplies a connected neighbourhood basis and proves
`BernsteinPlane.locallyConnectedSpace`.

A separate mathematical review checked convex containment at width zero,
compactness of the full square parameter, positivity and injectivity of the
rectangle, the restricted separation argument, and the subtype-ball identity.
The two new proof pages agree with the declarations, including empty convex
intersections. Existing canonical implications now also give failure of
biconnectedness and of having a dispersion point; these derived values are
not stored. The fresh staged report settles 54 of 57 main properties.
Complete metrizability, second category and sigma compactness remain proof
work, not asserted open questions. The arbitrary paired-choice carrier has
not been replaced by a more specialised construction.

The real content generator passed on an isolated scratch copy containing the
updated space and its supporting plane theorem. The generated Lean check
compiled successfully with warnings treated as errors (19,286 jobs), checking
all seven direct values, five results and the general theorem. Temporary check
modules were removed afterwards. This is a staged checkpoint; canonical
content and the published grid are unchanged.

## Category constraints and definition audit

The three remaining cells must be treated together. The new endpoint lemmas
`isMeagre_univ_of_sigmaCompactSpace`,
`not_sigmaCompactSpace_of_secondCategory`, and
`not_completelyMetrizable_and_sigmaCompact` prove that sigma compactness would
make this carrier meagre in itself, that second category would therefore
exclude sigma compactness, and that complete metrizability and sigma compactness
cannot both hold. Every compact subset is closed with empty relative interior;
a countable compact cover is consequently a countable nowhere dense cover.
The last conclusion uses the nonempty carrier and the Baire category theorem.
The endpoint compiled with warnings treated as errors (5,456 jobs). Separate
review checked relative closedness, the covering equality, and nonemptiness
in the Baire contradiction. These are conditional constraints, not new grid
values; coverage remains 54 of 57.

The primary text of Michał Ryszard Wójcik's 2008 dissertation,
[Closed and connected graphs of functions; examples of connected punctiform spaces](https://www.apronus.com/math/MRWojcikPhD.htm),
was checked in its discussion immediately before the appendix. Its Bernstein
hypothesis requires both sides to meet every continuum-sized compact set.
Its hereditary Baire argument uses a compact set extracted from a residual
set, with no connectedness guarantee. That argument therefore does not apply
to the book's enumeration of nondegenerate closed connected sets alone.
No category conclusion from that stronger hypothesis is imported here.

A route still requiring formal work for sigma compactness is the countable
closed-sum theorem for dimension zero: compact subsets of this carrier are
totally disconnected and hence zero-dimensional, so that theorem would make
a sigma-compact carrier zero-dimensional, contradicting its nontrivial
connectedness. A search of the pinned dimension modules found finite clopen
refinement lemmas but no ready-made countable closed-sum theorem. Complete
metrizability likewise requires an additional argument, such as constructing
paths in a locally connected completely metrizable space. Neither route is
being recorded as a completed proof.

## Failure of sigma compactness

`Wip/CompactAvoidance.lean` now proves a general obstruction: a preconnected
normal Hausdorff space with a countable cover by compact totally disconnected
sets is subsingleton. The proof uses the complete uniform metric on bounded
continuous real functions. Nonvanishing on a fixed compact set is open. It is
dense when the compact set is totally disconnected: binary Urysohn separation
of the sublevel and superlevel sets permits a uniformly small perturbation
avoiding zero. The Baire theorem gives simultaneous avoidance on a countable
cover. Approximating a Urysohn function with opposite signs at two distinct
points contradicts the intermediate value theorem.

`BernsteinPlane.isTotallyDisconnected_compact` checks the compact subsets of
the exact carrier: the ambient closure of any connected subset stays compact
inside the carrier and is therefore subsingleton by the complement-hitting
property. Applying the new obstruction proves `not_sigmaCompactSpace`.
The two vertical lines at zero and one witness that the carrier is not
subsingleton. The endpoint compiled with warnings treated as errors (5,462 jobs).

A new general theorem page, a compact-subset result and the negative sigma
compactness value are staged. Separate mathematical review checked the signs
and perturbation bound, openness of the avoidance condition, completeness of
the function space, the empty compact-set case, normality and Hausdorff
hypotheses, compact-to-closed conversion, and the two distinct witnesses.
The prose matches those declarations. The real generator on an isolated
scratch content copy passed, and its generated Lean check compiled with
warnings treated as errors (19,288 jobs). Temporary check modules were removed.
The fresh staged report settles 55 of 57 main properties, with no source
disagreements. Complete metrizability and second category remain unresolved
proof work; canonical content is unchanged.

A promising next route to complete metrizability is the complement. It too
meets every nondegenerate closed connected plane set, and every compact subset
of it is totally disconnected by the carrier-hitting property. Generalising
the connectedness and compact-cover arguments to both sides should rule out
sigma compactness of the complement. A G-delta carrier would have a complement
which is a countable union of closed plane sets, hence sigma compact. Finishing
this route also needs the converse complete-metrizability/G-delta embedding
lemma; only the forward G-delta-to-complete-metrizability direction was found
in the pinned Mathlib search. None of this next route is yet claimed proved.

## Failure of complete metrizability

The connectedness proof now exposes `isPreconnected_of_meets`, allowing its
application to both sides of the paired-choice construction. Compact subsets
of the complementary subspace are totally disconnected by the carrier-hitting
property. The compact-cover obstruction therefore also proves
`not_sigmaCompactSpace_compl`. A G-delta carrier would have a complement which
is a countable union of closed plane sets, each sigma compact; this proves
`not_isGδ_carrier`.

`Wip/DenseCompleteGDelta.lean` supplies the missing embedding lemma: a dense
completely metrizable subspace of any Hausdorff space is G-delta. Use a compatible
complete metric on the subspace and lift each of its radius 1/(n+1) balls to
an ambient open set. The unions of those lifts contain the subspace. At a
point in all the unions, the traces of ambient neighbourhoods form a proper
Cauchy filter. Completeness supplies a subspace limit, and Hausdorff uniqueness
of the ambient limit shows that the original point belongs to the subspace.

Combining these results proves `not_completelyMetrizableSpace` for the exact
carrier, without changing its choices. The endpoint passed with warnings
treated as errors (5,464 jobs). The new negative value, a complementary-subspace
result and the general dense-complete G-delta theorem have staged proof pages.
A separate mathematical review checked the two-sided intersection hypotheses,
closed compact images, the closed-set sigma-compactness step, the unchanged
subspace topology after choosing a complete metric, properness of the trace
filter, its small-diameter members, and uniqueness of its two ambient limits.
The proof pages match the declarations, including the empty ambient case of
the general theorem. The fresh staged report settles 56 of 57 main properties
without source disagreements. Only second category remains missing proof work.

The real content generator passed on an isolated scratch copy with the updated
space and supporting theorem pages. Its generated Lean check passed with
warnings treated as errors (19,290 jobs). Temporary check modules were removed.
Canonical content is unchanged; this remains a staged checkpoint.

## Explicit first-category choice and completed staged row

The final property required specifying the permitted choices more precisely.
The earlier carrier used unrestricted classical choices in each continuum;
no claim that second category is invariant under all such choices was proved.
The present representative makes an explicit additional choice inside a meagre
plane set, while keeping the book's enumeration and fresh-pair recursion.
This is a concrete instance of that construction, not a claim about every
possible paired-choice outcome. The staged definition states the restriction.

`Wip/BernsteinMeagreReservoir.lean` defines M as the countable union of affine
middle-thirds Cantor sets spanning all rational intervals [p,q], p<q.
Each copy is compact, totally disconnected and nowhere dense. Every nonempty
real interval contains such a copy and therefore continuum many points of M.
The plane set D=(M×R)∪(R×M) is meagre, since coordinate projections are continuous
open maps. Every nondegenerate plane continuum has a nonconstant coordinate
projection, whose connected image contains an interval. Its points in M give
continuum many preimages in the intersection with D. These claims are all proved.

The same continuum-length paired recursion is now applied to C_alpha∩D.
The cardinality lemma ensures that every stage has two fresh points even when
the continuum is singular. `BernsteinPlane.pairs_source_spec` explicitly proves
membership in the original C_alpha, distinctness of the pair, and avoidance of
both previous ranges. All previous carrier proofs were rebuilt against this
actual choice, including the continuum cardinality and the two hitting properties.
The new density/meagreness lemma shows that a dense subspace contained in an
ambient meagre set is meagre in itself, completing the negative second-category
entry. The endpoint passed with warnings treated as errors (5,478 jobs).

Separate mathematical review checked the affine formula, countability of the
rational index, compactness and total disconnectedness of every Cantor copy,
interval containment, the projection cardinality argument, and the exact
freshness requirements after restriction. The relative meagreness proof uses
closed nowhere dense covers and density, so it does not confuse ambient and
relative category. The staged prose was checked separately against each
formula and declaration. No source assertion was changed.

The fresh staged report settles all 57 main properties with no source
disagreements. Complete metrizability and weak local compactness now follow
negatively from the other recorded values; their redundant value records were
removed, retaining their independent proofs as result pages. The two reservoir
and relative-category theorems and the fresh-pair result have their own pages.
Canonical content is still unchanged at this staged checkpoint.

The real generator on an isolated scratch tree passed with all eight direct
values, ten supporting results and five general theorem pages. Its generated
Lean check passed with warnings treated as errors (19,292 jobs), verifying the
complete derived row against the explicitly constrained carrier. Temporary
check modules were removed. Next: move the nine supporting modules into
Spaces/Theorems, integrate the canonical content and run all publication gates.

## Canonical integration

The nine modules, space and five theorem pages have moved into canonical
locations. The root imports, module index, space group and generated checks
are updated. A clean own-library build passed with warnings treated as errors
(19,333 jobs), followed serially by environment lint. Both generator checks,
content validation, 664 Python tests (one optional clone check skipped) and the
strict 1,624-page site build passed. The canonical inventory is 246 spaces and
794 theorems, with 14,008 verified cells and the unchanged fourteen explained
open cells. Publication is tracked in the book-space integration note.

## Related Miller construction

The book Example131 pp.148–150 and pinned S000128 start inside an
indecomposable continuum meeting a square in Cantor-set-times-interval.
They impose composant and separating-curve constraints on the recursion.
The pinned description is marked ambiguous. Although the book's compressed
definition only says axiom of choice, Duda's 1961 primary research note
explicitly attributes Miller's construction to CH. The original Miller
paper and the continuum construction still need checking. No Miller
existence assertion is being entered from the compressed description.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
