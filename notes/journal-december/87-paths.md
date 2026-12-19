# 87. Twisted paths. Working notes

Question 0399 is about consistency of metrizability in general and stays separate.

## Sources checked before drafting
* Github #1006 and #1041 metadata from connector. Both merged, DRMacIver, contributions by
  Codex for OpenAI under MacIver, no exact model versions recorded in Lean. Verified copyright
  and disclosure across TwistedDisk and Crossing. Read notes/twisted-disk.md,
  notes/volume-one/crossings/research.md, notes/compact-lifts-and-crossings.md and compared
  to Lean. Both arms already in general theory apart from this narrowing of hypotheses,
  application, and synthesis. Neither arm depends on an unmerged result.
* Crossref DOI 10.1016/0166-8641(90)90106-C, bibliographic search "Filippov Gruenhage
  perfectly normal connected arcwise compacta", checked the earlier conclusion specifically in
  Nyikos, Classic Problems III, section 4 p.7 Related Problem F(a), twisted-nyik-0.txt lines
  299–302. No claim that these examples differ, or that Gruenhage's detailed construction
  has been checked. Gruenhage, Open Problems in Topology (1990), 197 Question 2.3, direct
  download twisted-survey-0.txt lines 3832ff for Rudin's consistency question.
* zbMATH Open: "perfectly normal" "locally connected", "Suslinian continua" by title,
  "Filippov" "perfectly normal", "perfect compacta" "basis", "locally connected"
  "Gruenhage", "countable-to-one" "metrizable" "connected". OpenAlex "perfect compacta"
  "Gruenhage" "Kunen", "perfectly normal" "path connected" "forcing", "Suslinian fibers"
  maps, "perfectly normal" "connected" "nonmetrizable", "light map" "metrizability"
  "continuum", "countable-to-one" "metrizable" "connected". Several other queries 404 or
  rate-limited, no inference from absence. Files twisted-oa*, twisted-zb*, twisted-doi*.
* arXiv:0808.2795 Kunen, Locally Connected HL Compacta, §2 (Filippov described there,
  see Lemma 2.3 and Theorem 2.5), §4 and Theorem 1.1, twisted-arx-0.txt. Related
  untwisted construction. arXiv:0903.0813 Banakh, Fedorchuk, Nikiel and Tuncali,
  Theorem 1 and Corollary 4, twisted-arx-1.txt: a light map controls weight via the
  Suslinian number, and under the Suslin hypothesis Suslinian continua are metrizable.
  Direct proof below for closed subsets in our ambient spaces, no Suslinian bound
  on the weight of a disconnected set required.

## Informal proof first

For a locally connected compact perfectly normal Hausdorff space X use the established
monotone projection lemma. Every countable family of opens can be saturated by one
projection to a compact metric space. Thus every closed F in X admitting a light map g
to a second countable Hausdorff space is second countable. Saturate X minus F and
ambient representatives of inverse basic opens for g. A projection fibre meeting F
is then in F and connected and g-constant, hence a singleton. Compactness embeds F.

Suppose p maps X continuously into an arbitrary metrizable Y. Assume each p-fibre has
no uncountable disjoint family of nondegenerate subcontinua, and every subcontinuum of
a fibre has a countable base. In the crossing argument the only use of MA was the latter
condition on connected fibres of a monotone metric refinement q (taking W saturated).
Those fibres are closed connected subsets of p-fibres. Hence OCA suffices. Keep the old
theorem by using MA on all such closed subsets. This refactor preserves both original
signatures. Previously the second-countability step occurred deep in the path argument.
It can be isolated for use with different hypotheses.

A convenient sufficient condition is that each fibre, separately, has a light map to
the line and a dense set of levels with countable preimage. Every nondegenerate connected
set in the fibre has a nontrivial interval as image, so it meets the countable union
of inverse images of a countable dense selection of such levels. Disjoint families
are countable. Closed fibres have countable bases by the light-map observation.
Every continuous countable-to-one map to the line is light, since countable subsets
of a completely regular Hausdorff space are totally disconnected. Circles have such
a map by the real coordinate, a value fixes the square of the imaginary coordinate.

Consequently OCA makes X locally path connected and if connected path connected.
If p identifies path endpoints then p is constant. This applies to every target above,
without surjectivity or a converse on paths. With Y the one-point compactification of
the plane it excludes even the weak requirement of constant projections with fibres
points or circles and surjectivity. Under CH the existing twisted disk after boundary
collapse gives exactly both sorts of fibres, and they are the path components.
This proves a conjunction of two conditional statements. No joint consistency claim.

## Further simplification before extending the formal proof

For the OCA theorem we can also remove heights altogether. If a countable subset D of
a closed fibre F meets every nondegenerate subcontinuum of F, saturate X minus F and
the complements of all singleton points in D. A nondegenerate projection fibre over F
would have to contain a point of D and thus be a singleton. Consequently F embeds.
Also the Suslinian condition is immediate by choosing distinct points of D. This gives
a more flexible OCA theorem. Retain the closed-subspace light-map criterion as a
separate result, and deduce the real function case via the countable transversal.

The CH example has no path connecting lifts of distinct sphere points. More generally
any map from a connected locally connected compactum onto a nonsingleton target that
identifies joined endpoints precludes path connectedness, hence local path connectedness,
hence metrizability by the complete metric argument used already. Bundle these three
obstructions for reuse without hypotheses on fibres or target.

## Countable closed covers, further application, informal proof

The property of having a countable subset meeting every nondegenerate subcontinuum
(also called countable continuumwise density) passes to subsets and is preserved by
countable closed covers in Hausdorff spaces. For any nondegenerate subcontinuum K
covered by closed pieces P_i, Baire gives a piece with nonempty relative interior.
Take a point x of that interior and a different point y of K. Shrink to a closed
neighbourhood H of x in K contained in that relative interior and missing y.
The component of x in H meets the closure of K minus H by boundary bumping, hence
contains another point. Its closure is a nondegenerate subcontinuum in P_i and K.
So the union of the countable transversals, restricted to the set being covered,
is again a countable transversal. In particular piecewise light heights on such
covers of fibres also suffice under OCA. This extends the compact linear cover
argument of CountableLinearCover.exists_countable_meets_subcontinua
(TinyBundle011, OpenAI model under David R. MacIver). Boundary bumping uses
connectedComponentIn_diff_inter_closure_nonempty in ForcingBaseTwin092, Claude
under David R. MacIver. No new external proof operator.

For the essay specialize the dense-height proof to a specified countable dense set S
all of whose levels are countable. Its actual inverse image, a countable union, works
by the same interval argument. On the unit circle S may be the rational real parts.
## Literature supplement and provenance

The additional cover argument prompted OpenAlex searches for “continuumwise dense”,
“countable” “nondegenerate subcontinuum” “Suslinian” and corresponding zbMATH Open queries.
The latter found L. Lum's review Zbl 0559.54027 of Piotr Minc's 1984 paper. Checked the
counterexample and attribution to Lelek in that review (twisted-zb3-2) and publication
details via Crossref (twisted-minc-0). EuDML timed out. The paper distinguishes the
transversal condition from Suslinianity by attributing Minc's example explicitly. The other
historical statements are likewise attributed. They are not claims of new proofs here.
Nyikos's exact p. 7 and reference [18] checked. Gruenhage's question 2.3 is on p. 90 in
his chapter “Perfectly normal compacta, cosmic spaces, and some partition problems”.
Kunen §4 Theorem 4.1 uses SOCA to obtain an uncountable discrete set given three patches
with only a single point of overlap. We follow the mechanism and use full OCA to get
countably many closed overlaps. The stated conclusion here and the cited theorem differ.

The two earlier main proofs, including OpenColouringFibres and the local complete metric
lemma in SparseTwin007 sections 7–10, were authored by OpenAI models under David R. MacIver.
The credit for the supporting separation lemma and boundary bumping is Claude under
MacIver, for initial FilippovDisk, the OCA statement and the calibre argument Gemini under
MacIver. Specific consolidated sections were checked rather than inferring contribution from
a whole bundled header. No listed contributor to unrelated sections was involved in these.
AI systems other than GPT-6 do not have reliable version numbers on the relevant sections.
The contributor is David R. MacIver, who directed the work and did not author the text.

## Claim map against the formal proof

Shorthand T = TopologyByExample.TwistedDisk, C = TopologyByExample.Crossing,
O = TopologyByExample.OpenColouring. Subject paths below are relative to
lean/TopologyByExample unless otherwise indicated. The Crossing/Suslinian module retains all original declarations. The three TwistedPath modules are abbreviated Light, Cover and Sphere.

* Abstract, summary, Theorem 1.1 and the paired public page. T.SphereResolution
  is the exact existential formula (X : Type, locally connected, connected, compact,
  perfectly normal, Hausdorff, continuous surjection to OnePoint ℂ, Joined iff
  equal images, fibres subsingleton or homeomorphic to Circle, both kinds exist).
  Surjectivity makes each subsingleton fibre a singleton. T.sphereHomeomorph uses
  onePointEquivSphereOfFinrankEq at Fin 3. T.sphere_alternatives is the conjunction,
  CH the equality of the continuum and aleph 1, OCA an explicit hypothesis.
  T.exists_over_sphere (Spaces/TwistedDisk) proves the affirmative arm.
  T.not_sphere_of_oca drops both existence-of-each-kind conditions and uses only
  Joined → equal image. Taking an arbitrary subpath gives the “constant on paths”
  formulation, or directly use joinedIn of the interval. C.obstructions_of_constant_paths
  bundles failure of path connectedness, local path connectedness and metrizability
  under any surjective map identifying joined endpoints with a nontrivial target.
  The last claim uses the complete metric argument, not a set-theoretic extra hypothesis.
* Theorem 1.2 and summary/abstract/essay applications. C.HasSuslinianFibres uses countable
  pairwise-disjoint families of nondegenerate compact connected subsets separately at
  each target point, without connectedness of entire fibres. C.HasCountableTransversal
  requires a countable subset of the specified set meeting all its nondegenerate
  subcontinua. (1) C.locallyPathConnectedSpace_of_suslinian_subcontinua, (2)
  C.locallyPathConnectedSpace_of_countable_transversals, (3)
  C.locallyPathConnectedSpace_of_light_heights and
  C.locallyPathConnectedSpace_of_countable_heights, (4)
  C.locallyPathConnectedSpace_of_piecewise_light. In (4) the formal pieces may even
  be closed in X and merely cover a fibre, since the proof intersects with the fibre.
  Fibrewise relatively closed pieces are closed in X because the fibre is closed.
  All four use OCA plus the indicated topological conditions and no MA. The final
  sentence is C.locallyPathConnectedSpace_of_suslinian_fibres with both hypotheses.
  No connectedness of X, separability of Y or surjectivity is needed in any of these
  five statements. Y may be in an arbitrary universe.
* Lemma 2.1. Theorems/TwistedDisk/Data defines T.dir, T.radial, T.Rich. Interpolation
  and Rotation prove T.interpolate_rotations, T.exists_rotation (positive radii,
  countably many punctured accumulation tests). Lemma 2.2 uses T.Request, T.Selection,
  T.exists_selection (Selection, including rank_closed, rank_requests, countable_isolated,
  fresh_point, distinct_centres) and T.exists_block (Block, including exists_window_centre).
  Requests are all nonconstant plane paths meeting the open disk including visiting at
  an endpoint. Tests for non-isolated earlier closed sets plus the images of open time
  windows force failure of every continuous choice of the coordinate. No first-hit
  assumption. T.plan in Spaces/TwistedDisk puts the rotations together.
* Section 3. T.Plan.closed_graph, instCompactSpaceSpace, continuousAt_dir, continuous_base,
  continuous_coord, coord_eq, onto are in Theorems/TwistedDisk/Graph. T.Plan.circle_fibre,
  fibres, pos_connected, instConnectedSpaceSpace and exists_circle are in Fibres.
  The explicit request for a circle is the real interval embedded into ℂ. Lemma 3.1
  uses T.Plan.instLocallyConnectedSpaceSpace (Local, especially ball_basis, centre_basis,
  ray_recover, sector). Lemma 3.2 uses T.Plan.instPerfectlyNormalSpaceSpace (Normal,
  shadow_mem_of_test and closed_eq). The formal proof retains countably many two-coordinate
  shadows rather than packaging them as a product, with the same separation test.
  The CH proof uses T.Plan.paths, then T.exists_sphere in Theorems/TwistedDisk/Sphere.
  There the quotient is represented as a one-point compactification. See continuous_collapse,
  local_image, pn_image, plane (the inverse unit ball homeomorphism, q / sqrt(1-|q|²)),
  proj_continuous, proj_surjective, proj_path, constant_from_finite and constant_projection,
  fibre_equiv, fibre_infty, fibre_classification and joined_of_eq. In particular the time
  set over a fixed finite value is clopen. This is also the essay's disk argument.
* Section 4. Hereditary Lindelöfness is
  TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  (Theorems/Separation). Cozero sets use perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.
  In Theorems/Crossing/Coordinates use C.inducing_singletons for the inverse and
  C.isolating_tests, C.union_tests, C.test_map, C.secondCountable_sUnion for Lemma 4.1.
  Lemma 4.2 uses C.projection_basis with tests on triples and C.preconnected_fibres_of_basis,
  C.monotone_projection (Projection) and C.refine_map (Suslinian). Range factorisation and
  the local connectedness of the quotient occur explicitly in the crossing proof.
* Proposition 4.3. C.secondCountable_of_light and C.HasCountableTransversal.secondCountable
  (Light). The former needs no T2 assumption on the ambient X and the corresponding page
  states that fuller version. Lemma 4.4 uses C.countable_meeting_of_light for a specified
  dense countable subset of good levels, C.exists_countable_meeting_of_light,
  C.HasCountableTransversal.of_light, and Set.Countable.isTotallyDisconnected in the
  countable-to-one case. Proposition 4.5 uses C.exists_subcontinuum_of_open,
  C.HasCountableTransversal.of_closed_cover (Cover), and the boundary-bumping proof
  connectedComponentIn_diff_inter_closure_nonempty in Theorems/ForcingBaseTwin092
  with connectedComponent_eq_iInter_isClopen. The disjointness implication is
  C.HasSuslinianFibres.of_countable_transversals, selecting distinct points.
* Section 5. The OCA formulation is SetTheory.OCA (Spaces/CompactHausdorffBatch10NSVGammaN).
  Lemma 5.1 is O.countable_colouring, O.overlaps_closed, O.countable_overlap_cover,
  O.isGδ_trivial_fibres and O.countable_family_meeting_fibres (Theorems/OpenColouringFibres).
  The more general statement on the corresponding page uses countable spread, T3,
  closed maps to a separable metric space and preconnected fibres. The proof encodes the
  bits by natural numbers. Lemma 5.2 is C.exists_compact_of_dense_sections
  (Crossing/HeightSelection, compact Hausdorff factors, nonempty height factor).
  Proposition 5.3 uses C.exists_residual_height (ResidualHeight), C.exists_avoiding_graph
  and C.compact_lifts_of_suslinian (Suslinian). The bad heights are Fσ, each section
  countable, and every fibre over an overlap sees every height by the intermediate value theorem.
* Section 6. C.compact_lift (Crossing/CompactLift), including contact, lift_contact,
  add_contacts, find_piece, colour_hits_patch, boundary_absurd, no_separation,
  connect_pairs and secondCountable_insert_points. Contacts indexed by complementary
  components are taken before the dense family of pairs in S × S. This is the proof for a
  locally connected subcontinuum L, not a reduction to an arc. W is an arbitrary subset
  containing the inverse image of L. The corresponding page states the general theorem
  without assuming the domain is locally connected, matching the compiled declaration.
* Lemma 7.1 uses TopologyByExample.locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  and LocallyConnectedPaths.exists_small_polygon, exists_polygon_refinement,
  exists_path_in_closure, exists_path_in_closure_complete in Theorems/SparseTwin007.
  Theorem 7.2 uses C.crossings_of_locallyPathConnected, C.joinedIn_of_crossingsIn and
  C.locallyPathConnectedSpace_iff_crossings in Crossing/Criterion, including the private
  tests_for_crossing, lift_joinedIn, connected_trace and path_projection. The connected
  trace and completely metrizable Gδ arguments use C.isConnected_of_connected_basis_trace,
  C.locallyConnectedSpace_of_preconnected_basis_trace and C.joinedIn_of_connected_basis_trace
  in Crossing/PathAvoidance. In the OCA proof of Theorem 1.2 the new
  C.crossing_of_projection_of_secondCountable isolates the one need for bases,
  C.HasSuslinianFibres.refine passes the disjointness hypothesis to the monotone
  refinement, C.crossings_of_suslinian_subcontinua supplies crossings, and
  C.locallyPathConnectedSpace_of_suslinian_subcontinua applies the criterion.
* Sphere obstruction and essay. C.circle_re_fibre_subset, C.circle_re_level_countable and
  C.circle_rational_marks give the actual countable set used in the essay. The latter
  meets even noncompact connected subsets containing two distinct points.
  C.exists_countable_height_of_circle handles the homeomorphic and singleton cases.
  C.HasSuslinianFibres.of_point_or_circle formalises the fibre property independently.
  C.locallyPathConnectedSpace_of_point_or_circle and C.constant_of_point_or_circle
  use an arbitrary metrizable target, removing surjectivity. The latter adds connectedness
  and applies PathConnectedSpace.of_locallyPathConnectedSpace. T.not_sphere_of_oca
  uses two specific distinct sphere values.
* Proposition 8.1. C.secondCountable_of_suslinian and its thin_fibres, intersecting_subfamily
  and no_strict_chain proofs in Crossing/SuslinianFibres, with
  TopologyByExample.CompactHausdorff.maAlephOne_ccc_caliber_omegaOne_univ in
  CompactHausdorffBatch11LocallyCompactParacompact. The downset topology on the chosen
  members is used there for the ccc argument. Here the same maximal incompatible family
  proof is specialised to principal downsets, with the order convention reversed from
  the larger-is-stronger formulation of SetTheory.MartinsAxiomKappa. The theorem assumes
  an explicit monotone-projection principle rather than local connectedness. Our page
  states this exactly, and Lemma 4.2 discharges the principle in the paper.
  C.crossings_of_suslinian_fibres and C.locallyPathConnectedSpace_of_suslinian_fibres
  finish the two-axiom result.

## Validation and independent review

Scoped builds and lints passed for the four affected modules. The draft catalogue passed 83 checks, including all 82 listed declarations and 18 page results. The independent reader checked all statements, proofs, credits, theorem pages and the ten-page draft. Revised the surjectivity, boundary visit and nonempty source hypotheses, the light-map definitions, the order convention and filter definition, and the precise OCA definition on the linked page. No proof changes were required. The integrated draft compiled cleanly.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
