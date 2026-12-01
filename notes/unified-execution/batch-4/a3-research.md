# A3: continuum constructions and shared indecomposability theory

Status: S21/S22 construction and profile parcel implemented, 1 December 2026.
The proof routes in the first-parcel sections below now have complete Lean
declarations. The continuing-scope section records outstanding obligations.

## Current parcel and ownership

The first parcel constructs the bucket-handle continuum and dyadic solenoid as
actual inverse limits, sharing compact-subset projection determination and the
indecomposable inverse-sequence criterion. It then develops the ordinary
indecomposable-continuum/composant consequences needed both for their full
profiles and for Miller's later construction.

Exclusive paths are `lean/TopologyByExample/Wip/A3*.lean`,
`staging/theory/a3/`, `staging/spaces/bucket-handle/`, and
`staging/spaces/dyadic-solenoid/`; recoverable work stays under the ignored
A3 notebook. A2 is canonical. The new modules reuse its confirmed canonical module map
without editing or duplicating its inverse-limit and boundary-bumping proofs.

## Sources checked for this parcel

Nadler, *Continuum Theory: An Introduction*, sections 2.5–2.9, pp. 20–22,
and Exercise 2.16, p. 25, were read directly. Section 2.6 determines a compact
subset of an inverse limit from all of its coordinate images. Section 2.7 gives
indecomposability when every two-subcontinuum cover at one stage has a member
whose bonding image fills the preceding stage. Sections 2.8 and 2.9 specify
circle power maps and the interval tent map, respectively.

The bucket-handle uses the map `t ↦ min (2t) (2 - 2t)` on the unit interval.
It is a genuine inverse limit of intervals, not the punctured fan. The dyadic
solenoid uses `z ↦ z²` on the complex unit circle. Its compact group structure and translation homeomorphisms are proved on that
actual carrier. Both complete profiles settle all 57 main properties; each
uses eight direct values. The profiles coincide, and the distinct defining
constructions independently justify the two examples.

## Shared proof route

For a compact subset A of an inverse limit and a compatible point x, the sets
of points of A agreeing with x at coordinate n are decreasing compact sets.
If every coordinate fiber is nonempty, their intersection gives x in A.
Thus compact subsets are determined by their projection images.

Given a two-subcontinuum cover A,B of the inverse limit, the bonding hypothesis
makes one coordinate image of A or B full at every stage. Once a lower image
is not full, no later one can be full. Hence one of A or B has every image
full, and the compact-subset theorem makes it the whole limit. Surjectivity
and connectedness hypotheses must be retained exactly.

For the tent map, a connected set containing zero and one-half, or one-half
and one, maps onto the interval. For squaring on the circle, a connected set
missing both roots of a point lies on one side of the two-point separation;
the complementary cover member contains a closed semicircle and maps onto
the circle. These arguments are now proved, not supplied as assumed fields.

The reusable composant results are now proved: proper subcontinua of an
indecomposable continuum have empty interior; a second-countable compact
Hausdorff composant is a countable union of proper compact connected sets;
composants of nondegenerate continua are dense; indecomposable composants are
equal or disjoint and, under second countability, proper by Baire category.
Paths remain in a composant, giving the non-path-connectedness theorem.
Nadler 6.3, 6.18–6.19 and 11.14–11.18 were directly checked for this route.
Cardinality continuum, the special planar region and the curve selection
demanded by Miller remain further obligations.

Exercise 2.16 was checked in full: the solenoid has a compact abelian
topological group structure, is homogeneous by translations, and every proper
nondegenerate subcontinuum is an arc. The last assertion is proved by an
injective coordinate projection and a rotated principal-argument coordinate.
For the bucket-handle, cofinal occurrences of the tent turning point force
full coordinate images; a proper subcontinuum therefore has eventually
injective bonding restrictions, giving its own proper-subcontinuum arc theorem.
Both arc conclusions are actual homeomorphism-existence declarations.

## Continuing A3 scope

T09: reuse the existing complete locally connected ⇒ locally path connected
and Hausdorff path ⇒ arc results. The genuine remaining theorem is the
Hahn–Mazurkiewicz characterization, including an actual surjection from the
interval onto every nonempty compact connected locally connected metric space.

T10: monotone inverse limits of dendrites, arc-like inverse-limit representation
by intervals, and planar embeddings remain. Nadler 10.36 and 12.19–12.20 are
the required source scope; no generic predicate alone discharges them.

S23: Nadler 2.27, pp. 28–30, was read directly. Repeated insertion of copies of
the sine continuum at a scheduled continuumwise dense set must be constructed.
The inverse limit must be arcless and hereditarily decomposable. A wedge of
pseudo-arcs has the wrong hereditary property and is not a substitute.

S24: Nadler 10.37, pp. 181–185, requires the actual increasing branching model,
a controlled inverse-limit/plane realization, and universality for dendrites.
Merely proving a Peano-continuum property profile does not discharge this item.

Miller: preserve the checked original audit in the A2 prerequisite note. Its
ambient indecomposable plane continuum must have a perfect-set-times-interval
region. The pseudo-arc cannot supply it. A proposed bucket-handle realization
must separately prove the required plane geometry before being used. CH enters
both the transfinite avoidance and the countable-stage curve construction;
no CH-free selection claim is inferred.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
