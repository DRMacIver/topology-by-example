# Study automation batch 5: staged construction candidates

The owner resumed study execution on 2 December 2026 and requested three
parallel formalisation parcels, followed by mechanical construction search.
The baseline is 445 checked ZFC patterns and five additional checked diamond
patterns, out of 1,077 candidates. The 627 other patterns remain unresolved.
These baseline counts are historical. Current checked results are recorded below.

## Ownership and expected outcomes

| Parcel | Owner | Expected study client | Status |
| --- | --- | --- | --- |
| [Solomon scattered space](batch-5/solomon.md) | `formal_katetov` | One ZFC pattern | Integrated and checked |
| [Cantor cone with Suslin height](batch-5/suslin-cone.md) | `formal_long_product` | Three patterns under a binary Souslin-tree hypothesis | Integrated and checked |
| [Good's Dowker manifold](batch-5/good-manifold.md) | `formal_pathless_cone` | Six patterns under a stated club-guessing principle | Ordinal foundation checked; geometry active |
| Integration and propagation | Coordinator | Checked construction consequences and reproducible certificates | In progress |

The candidate registry `staging/candidates.json` distinguishes integrated
checked targets from Good's remaining expected targets. In particular,
the Suslin height must be a bounded compact interval, not the whole line; the
Good construction needs the stronger combinatorial principle in its source,
not an unverified attribution to ordinary diamond. A precise established
non-topological theorem may be deferred with its exact formal statement,
citation and disclosed dependency. The topological constructions themselves
must be proved.

Workers own disjoint Wip and staging paths, build only their changed endpoints,
and keep resumable notebooks. They deliver substantial construction packages,
not a stream of individual supporting-lemma milestones. The coordinator owns
shared files, the pending product-universe repair, promotion, search, generators
and final validation. No worker runs global tests, cleans the library cache or
changes Git state. Independent mathematics and exposition review precedes
promotion. New spaces may have partial profiles; the 28 study properties are
the priority.

Run inexpensive propagation as verified interfaces become available, retaining
partial profiles. Compile delta certificates before counting new resolutions;
refresh the full ZFC and conditional bundles once the integration is coherent.
Use one combined clean own-library build/lint and full pytest finishing gate;
do not repeat site and generator checks already covered by pytest. Check CI
nonblockingly at natural checkpoints and continue local work without waiting.

## Initial integration

The existing paracompact-times-compact theorem now allows independent carrier
universes. Its proof remains Mathlib's product instance; the targeted build
passed. This repairs the failure of the previously generated conditional
Dieudonne-plank/Nyikos-space witness without changing the mathematical statement.

The independently reviewed open-extension arc package is promoted as
`Theorems/OpenExtensionArcs.lean` with three canonical transfer records. The
coordinator checked the endpoint replacement argument, its nontriviality
hypothesis, and both directions of the local characterization against the
declarations and clauses. No mathematical or exposition issue remained.
The regenerated ContentCheck and SliceCheck endpoints both passed with
warnings treated as errors. This was a warm dependent rebuild, not the final
clean-library gate.

Tracked-recipe propagation generated 449 ZFC patterns in 14.3 seconds, exactly
four beyond the 445 baseline. Its complete certificate passed in 775.0 seconds.
Conditional replay checked 15 additional diamond patterns, retaining the five
previously accepted patterns and checking ten more. Linking the conditional
run to the checked ZFC bundle reports **464 checked resolutions and 613
remaining**. All 1,181 Python tests passed in 299.28 seconds, including content,
generated-file freshness and strict/draft site builds. The clean-library gate
is deferred to the combined candidate integration; this checkpoint is on local
main as `eb22c47c`, not yet pushed. See [verification](batch-5/integration-1.json).
Outputs are under `work/study-automation/batch5/`.

The Suslin audit found that the old D3 interface assumes a complete
nonseparable ccc ordered topological line; it does not prove existence from
diamond. The parcel now includes the tree-to-line bridge. A precise normal
splitting Souslin-tree existence principle, with a relative-consistency
citation, is an acceptable direct combinatorial context. Proving its
implication from diamond is a later refinement. Good's parcel similarly uses
the precise club-guessing-star principle instead of formalising V=L itself.
Neither change admits a topological construction as an unproved assumption.

## Candidate integration and propagation

Solomon's actual three-layer construction and all 28 study properties passed
Lean and independent mathematical/exposition review. Its six minimal value
records leave seven properties outside the study unknown. The dense-interior
Baire obstruction was consolidated into the existing decreasing-closed-set
module; the older continuous dense-trace theorem is now a corollary.

The normal binary Souslin-tree record has no topological conclusion. The new
lexicographic-order and Dedekind-completion proofs construct the line from
that combinatorial input. Its nowhere-separable reduction supplies a bounded
compact height interval for the Cantor cone. Both spaces have all 28 study
properties checked. The line's full main profile is known; the cone leaves
two cardinality properties unknown. No formal diamond-to-tree implication is
claimed. The [source audit](batch-5/suslin-source-coverage.md) and independent
review are retained with the worker handbacks; the promotion map records the
canonical modules. Superseded implementation copies were removed.

A 3,000-evaluation unconditional search took under two seconds of search time
and produced five additional ZFC patterns. A five-witness delta certificate
proved their exact Boolean rows and actual existence, with standard-axiom
checks. One is Solomon's profile; four are further open-extension consequences.
The conditional search checked the Suslin line, its two-copy sum and the
compact Cantor cone in the direct tree context. They do not overlap the
15 checked diamond patterns. Thus **454 ZFC patterns plus 18 additional
conditional patterns give 472 checked resolutions and 605 remaining**.
See [delta evidence](batch-5/integration-2.json). The tracked recipe files
include every selected witness. Warm canonical ContentCheck/SliceCheck passed
with warnings treated as errors. The combined clean-library build passed in
248.0 seconds, lint in 25.8 seconds, and all 1,181 Python tests in 406.27 seconds
while the clean build ran in parallel. The suite includes content validation,
generator freshness and strict/draft site builds. Fresh tracked-only replay
reproduces all 454 ZFC patterns and checks the 18 additional conditional patterns.
The complete tracked-only 454-witness classification bundle passed in
678.1 seconds. This integration was pushed to main as `36c1ddba`; no CI wait
blocked continuing work.

## Remaining Good manifold work

The actual ordinal topology, its compact clopen bases, normality, and failures
of countable metacompactness and complete normality are proved under the exact
club-guessing-star principle. This is not yet the manifold and closes no new
study pattern. The countable plane-exhaustion theorem is now fully proved, including
arbitrary independent carrier universes and the coherent cofinal-stage client.
Its six modules and two theorem records passed [independent review](batch-5/brown-review.json).
The nine frozen ordinal-foundation modules and their four public records also
passed [independent source and exposition review](batch-5/good-ordinal-review.json).
Both remain staged for the next coherent integration. The remaining
[geometry parcels](batch-5/good-geometry.md) construct the controlled planar
attachments and final assembly/normality. No presumed charts or topology existence statements are admitted
as axioms.

The journal version, *Dowker, products and manifolds*, Topology Proceedings 20
(1995), pp. 123–143, was checked as well as the later author manuscript.
Rendered pp. 137 and 139 retain the incompatible literal strip/fibre support
conditions and the erroneous final separator formula. The proofs must supply
achievable support conditions and actual open separators. The elementary
compression/expansion proof of Brown's theorem in Daverman–Venema,
*Embeddings in Manifolds*, Lemma 6.2.3 and Theorem 6.2.4, pp. 285–286,
provides a route to countable exhaustion without an additional manifold
classification project.

The next [reviewed foundation checkpoint](batch-5/good-geometry-foundations.json)
contains 27 further Lean modules. Retained insertion charts give compact fibre
envelopes with compact clopen origin traces. Supported radial motions glue over
disjoint locally finite supports and produce an actual joined plane. Distance
to a closed barrier gives a continuous slit coefficient with arbitrary uniform
bounds on the selected compact heads. The coordinate extension and exact sum
completion retain the old topology and the new fibre topology; both have
independent universe clients and passed a separate mathematical review.

The surface carrier, initial stage and escaping ladder bands are constructed.
For any actual stages satisfying the listed controls, the origin copy is closed,
both ordinal obstructions transfer, and the surface is normal. The normality
proof uses compact strip projections and countable intersections of clubs,
then closed normal longitude cuts and lower bands. It supplies actual open
separators in place of the source's defective formula. The general locally
finite closed-cover and real-product normality lemmas have checked staged
theorem records and independently reviewed prose.

These are foundations and implications, not an existence theorem for the
manifold. The remaining construction must extend the earlier plane stages
across the right strip collar, connect the moved heads to the relative slit
coordinates, and perform the simultaneous ordinal/stage recursion. No study
pattern is credited yet. Targeted warning-free builds, environment lints,
standard-axiom checks and independent reviews passed. The canonical content
and classification inputs are unchanged, so the completed global gates are
reused instead of repeated.

The following [controlled attachment checkpoint](batch-5/good-controlled-attachment.json)
constructs the old-stage topology from the earlier stages and original strip.
Collar extensions give an increasing plane exhaustion, including at successor
stages. Rank-selected supported motions preserve the missing strip end and
avoid the closed set of forbidden origins. Native strip coordinates and a flat
coefficient give uniform convergence of entire compact fibre envelopes under
the explicit relative slit map. The exact sum completion supplies the new
fibre, its retained insertion chart and continuous blowdown.

The origin topology is induced by the literal origin inclusion. Lower-rank
neighborhoods and compact-tail convergence then recover the ordinal profile
and both obstructions from this same topology. Exact clients also combine
these with surface normality. Independent reviews and targeted checks passed;
the checkpoint records exact source hashes. The remaining task is to assemble
all local controls in the extension step and instantiate the proved coherent
recursion. There is still no claimed manifold witness or additional study gain.
Unchanged canonical verification is reused.

## Completed Good integration

The positive attachment, preservation of all local controls and coherent
transfinite recursion are complete. The selected `GoodManifold.Space h` requires
only the stated club-guessing-star principle. Its actual induced origin topology
supplies the closed obstruction copy; no identification with the separately
constructed ordinal example is assumed. The definition now specifies the fixed
origin trace and exact new-fibre parametrisation required by the proof.
Independent mathematical and exposition review passed; see the
[review](batch-5/good-integration-review.json) and
[promotion map](batch-5/good-promotion-map.json).

The space has six minimal direct facts, which the existing canonical deduction
rules expand to all 28 study coordinates. Eight other main properties remain
unknown. The integration also publishes the already reviewed ordinal, plane
exhaustion and normality theorems, plus the existing closed-subspace countable
metacompactness result. No new implication clause is needed.

The initial 3,000-evaluation construction search finds the six forecast
patterns. A further 100,000 evaluations, about 28 seconds of search, finds a
seventh: the sum of the manifold times an indiscrete space with a Bernstein
connected set. Two further bounded resumptions find no additional pattern, so
search stops without an exhaustion claim. All seven exact witness/existence
proofs pass under club guessing. Together with the 15 diamond and three
Souslin-tree patterns they give **479 checked resolutions and 598 remaining**.
All selected recipes are tracked.

The clean own-library build passes without warnings in 272.7 seconds; full lint
passes in 23.0 seconds. All 1,181 Python tests pass in 444.81 seconds while the
build runs in parallel, including content, generated-file and both site modes.
The complete refreshed 454-witness ZFC classification passes in 737.5 seconds.
The linked 25-pattern conditional run reuses its checked proofs and records the
distinct union. [Integration evidence](batch-5/integration-3.json) binds the
counts, assumptions, exact generated sources and verification results.

All three requested candidate packages are now integrated. The study itself
remains incomplete and is not yet the published seventh study. The next
[automation parcel](proof-reuse.md) addresses the broad import and manifest
invalidation that required recompiling unchanged ZFC proof bodies for this
conditional-only mathematical addition. It preserves kernel verification and
adds a fresh-context interface check; it is planned, not yet implemented.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
