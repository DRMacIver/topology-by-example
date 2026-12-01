# Complete Erdős space: construction and outstanding obligations

S01 and the ordinary Erdős carrier/profile are now integrated in the combined tree.
T14 still requires ordinary small inductive dimension one on the existing `ErdosSpace`
type. Current ownership is parcel A1 of the [unified plan](../../plans/unified-completion.md).
The checkpoints below are historical; do not start a second ordinary-space construction.

## Source and model

Erdős, *The dimension of the rational points in Hilbert space* (1940),
pp. 734–736, defines the positive reciprocal-coordinate subspace of real ℓ²
and takes its closure. The paper proves dimension one and records a
homeomorphism of this closure with its square.

`Spaces/CompleteErdos.lean` defines the coordinate-restricted model: real
square-summable sequences with every coordinate in
`{0} ∪ {1/(n+1) : n ∈ ℕ}`. The metric is the inherited ℓ² norm metric,
not the product topology. `Spaces/ErdosClosure.lean` now proves equality with the source's closure.

## Verified foundation

- The coordinate alphabet is compact and countable.
- The coordinate-restricted set is closed in ℓ², hence complete.
- It is nonempty, with the zero sequence as a point.
- It is totally disconnected: each continuous coordinate image of a
  preconnected subset lies in a countable real subspace and is a singleton.
- Each stage of vectors supported in the first `n` coordinates is countable.
  The finite truncations converge in norm, so their union is dense. Thus the
  space is separable and second countable.

The standalone module passes `lake build ... --wfail` and the environment
linter. Scratch instance checks confirm completeness, total disconnectedness,
separability and second countability. The closedness and density proofs use
only `propext`, `Classical.choice` and `Quot.sound`.

## Closure identification

`TopologyByExample.CompleteErdos.closure_positiveCarrier` proves equality
with the original closure. The approximations
leave every nonzero coordinate unchanged and replace zero coordinates with
`1/((k+1)·2^i)`. These are positive integer reciprocals, and their norm error is
bounded by the norm of the scaled geometric sequence. The bound tends to zero.
Closedness supplies the opposite inclusion.

The positive-coordinate subset is dense in the relative topology as well. It is
disjoint from the dense union of finite-coordinate stages. Since every dense set
contains each isolated point, no point is isolated; `PerfectSpace` is proved.
The two modules pass warning-free builds and environment lint; closure equality
and the non-isolation theorem use only the three standard axioms.

Independent statement audit: the closure is taken in the ambient norm topology,
all reciprocal denominators are positive integers, arbitrary zero-coordinate
sets are allowed, and the relative density theorem uses the inherited subtype
topology. No assertion about dimension or the square is used in these proofs.

## Homeomorphism with the square

`Spaces/ErdosSquare.lean` defines `squareHomeomorph`. Its forward map extracts the
coordinates at `2i` and `2i+1`; its inverse interleaves two sequences. Both maps
preserve the allowed coordinate set. Coordinate restriction along an arbitrary
injection is formalised as a continuous linear map with norm at most one.
Joining on the disjoint sum of indices has squared norm equal to the sum of the
two squared norms, and consequently is bounded for the product maximum norm.
These bounds prove continuity for the actual norm topologies.

The module passes a warning-free build and environment lint. The homeomorphism,
restriction estimate and squared-norm identity use only the three standard
axioms. A separate statement audit checks that the domain is the actual
coordinate-restricted space, the codomain is its ordinary topological product,
both inverse identities are proved, and no product-topology assumption on the
ambient sequence space is used. This discharges the source's square claim.

## Dimension proof infrastructure

`Spaces/ErdosMonotone.lean` proves that nonnegative, coordinatewise increasing,
norm-bounded sequences in real ℓ² converge in norm. The coordinate supremum is
in ℓ² by the bounded-pointwise-limit theorem; dominated convergence for squared
coordinate differences gives norm convergence. It also proves that coordinates
of any ℓ² sequence tend to zero, and that single-coordinate perturbations whose
amplitudes tend to zero converge to the zero vector.

`Spaces/ErdosBoundaryStep.lean` defines insertion of a positive reciprocal at a zero
coordinate. These insertions converge back to the original vector as the
denominator tends to infinity. Thus an open neighbourhood admits an insertion.
For an open set contained in the norm unit ball, the least successful denominator
is greater than one, and the next larger reciprocal lies outside the set.
Both modules pass warning-free builds, environment lint and standard-axiom checks.
The recursive argument below now uses these supporting results to prove failure of zero-dimensionality.

`Spaces/ErdosBoundary.lean` completes the lower-bound argument. Starting at the
zero vector in a hypothetical clopen neighbourhood contained in the norm unit
ball, it fills successive zero coordinates using the proved step. The increasing
bounded sequence has a norm limit. The chosen reciprocal index is positive;
minimality supplies an outside point at the next larger reciprocal. The gap
between these reciprocals is at most twice the corresponding coordinate of the
limit. Those coordinates tend to zero, so the exterior sequence has the same
limit as the interior sequence. Closedness of the neighbourhood and its
complement gives a contradiction. The clopen basis characterization then proves
`not_zeroDimensionalSpace`.

The module passes warning-free build, environment lint and standard-axiom checks.
A separate statement audit confirms that the recurrence retains membership and
finite support at each stage, uses the norm topology for both limits, and proves
the outside points are in the same space. The contradiction concerns an actual
clopen neighbourhood of the zero point; it neither assumes nor proves a
homeomorphism moving arbitrary points to zero. The upper dimension bound is established in the next parcel below.

## Small inductive dimension exactly one

`Spaces/ErdosNormTopology.lean` proves a general real ℓ² convergence result for
arbitrary filters: coordinate convergence plus convergence of norms implies
norm convergence. Finite heads converge directly. The squared tail norm is the
full squared norm minus the finite sum of coordinate squares, so tail norms
converge too; a three-term triangle estimate finishes the proof.

`Spaces/ErdosDimension.lean` proves that the coordinate map from each metric sphere
in complete Erdős space into the countable-coordinate product is inducing.
For a sphere centered at any point, subtracting the center makes the norm
constant; the convergence theorem applies. Each coordinate alphabet is a
countable real subspace and is zero-dimensional. Products and subspaces preserve
zero-dimensionality, giving it for the sphere and the frontier of each metric
ball. The metric-ball basis gives small inductive dimension at most one.
Together with `not_zeroDimensionalSpace`, the declaration
`smallInductiveDimension_eq_one` proves the exact value one.

Both modules pass warning-free builds and environment lint; the convergence,
sphere and dimension results use only the three standard axioms. A separate
statement audit checks arbitrary sphere centers and radii, the inherited norm
metric, the ordinary product topology of the coordinates, and the inclusion of
ball frontiers in spheres. No unproved equivalence of dimension conventions is
used: the exact formal statement is **small inductive dimension one**. Final
exposition must name this convention rather than claim that covering or large
inductive dimension has separately been formalised.

## Complete property profile

`Spaces/ErdosProfile.lean` proves total separation by the continuous injective
coordinate map into the product of the coordinate alphabet. It proves
cardinality continuum using a Cantor-space injection into a nonempty perfect
complete metric space and the second-countable Hausdorff upper bound. Absence
of isolated points is also recorded explicitly.

`Spaces/ErdosNonSigmaCompact.lean` proves every compact subset has empty interior.
Every nonempty open set contains a finite-support point. Fix a sufficiently
small positive reciprocal, and insert it at successively later zero coordinates
of that point. The resulting sequence stays in the open set and its distinct
terms have a common positive lower bound on their distances. No compact metric
set contains such a sequence. Since the whole space is nonempty and Baire, it
cannot be a countable union of compact sets with empty interiors.

The six minimal direct facts are complete metrizability, separability, total
separation, cardinality continuum, failure of zero-dimensionality and failure
of σ-compactness. Existing implication closure settles all 57 main properties,
with no contradiction. Its complete signature matches none of the existing
223 spaces, either unconditionally, under CH or under its negation. The scratch
Lean profile check verifies the exact six assertions. Both new modules pass
warning-free builds and environment lint; the cardinality and compact-subset
proofs use only the standard axioms. This is not yet a promoted database entry.

Independent mathematical audit: the separated sequence uses a fixed positive
amplitude and distinct tail coordinates; all its terms stay in the same open
ball and satisfy the reciprocal-coordinate restriction. The compactness
contradiction uses a strictly increasing convergent subsequence. The Baire step
uses completeness and nonemptiness, and each compact set is closed because the
space is Hausdorff. No implication from total disconnectedness to
zero-dimensionality is assumed.

## Remaining requirements

1. The closure identification is complete; retain its exact definition when
   preparing the space page.
2. The lower and upper bounds for small inductive dimension are complete;
   include the exact dimension theorem and supporting sphere result at integration.
3. The square homeomorphism is complete; include its result page at integration.
4. The main-property proofs and signature comparison are complete. Add the space
   with its six direct values, result pages and reusable theorem pages.
5. Check bibliography and exposition separately, then run all integration gates
   and inspect the generated site and proof links.

This is an isolated proof checkpoint, not a completed space or a site publication.

## Integration complete

Complete Erdős space is integrated in the task worktree with all 57 main properties settled from six direct values, seven result pages and five supporting theorem pages. The source closure, square homeomorphism and small inductive dimension one are proved. Its signature differs from all 223 preceding spaces under CH and its negation. Ten Lean modules were promoted. The separate exposition audit passed. The clean warning-free Lean build (19,293 jobs), full lint, content validation, both generator checks, all 658 Python tests and strict site build passed. The site has 1,613 pages; all 561 local links across the new space and five theorem pages resolve, including 19 Lean proof links. The database has 224 spaces and 825 theorem records, with the same seven open cells and 72 pinned source differences. No merge, push or deployment was performed.

The earlier remaining-requirements list is retained as the execution checklist;
all five items have now been discharged for S01. Ordinary Erdős space and its
part of T14 remain pending.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
