# Verification map for TBE-J-00100

All declarations below have prefix TopologyByExample unless qualified
otherwise. The accompanying paper.yaml lists the public declarations.
The proofs checked here use only the main library. The independently
checked solutions to the three named questions are corollaries.

## Text and web essay

- The abstract, introduction and essay summarise the main theorem, the
  two transfer results, generic points and the last corollary. All are
  covered below. The definition of core-compactness is the open-cover
  definition in DomainTheoryProperties. Existing historical results
  are attributed, including TBE-J-00068 on local compactness under the
  d-space axiom. The latter is formally proved by
  CountableCoherentCore.locallyCompactSpace_of_dSpace and
  CoherentFirstLocal.locallyCompactSpace_of_dSpace.
- Section 2 uses Theorems.FiniteLower for FiniteLower.one, hit,
  generators, embedding, cont_join, upward, the CoherentSpace instance
  and private compact_inter, hit_compact and the CompactSpace instance.
  The Countable instance there and generateFrom_hits in
  Theorems.FiniteLowerCore give both countability claims. Theorems.FiniteLowerTransfers
  has compactSpace_of_finiteLower and weaklyLocallyCompact. Its proof uses
  the compact saturation of the singleton image. The asserted compactness
  of the smaller hit itself is hit_compact in the first file.
- Theorem 2.2 uses Theorems.FiniteLowerCore, lift_way applied to
  cont_one in shrink_wayBelow_hit and to cont_join in the intersection
  step of the CoreCompactSpace instance. The product proof is
  WayBelowOpen.prod in Theorems.DomainTheoryOperatorTransfers. The
  converse is coreCompact_of_finiteLower, combined in coreCompactSpace_iff.
- Section 3 uses Theorems.FiniteLowerIrreducible. Theorem 3.1 in order
  uses isClosed_inside, isIrreducible_inside, join_mem, eq_inside,
  nonempty_preimage_one, preimage_inside, closure_singleton_eq_inside,
  isGenericPoint_inside_iff, quasiSober_iff. Corollary 3.2 uses
  quasiSober_of_finiteLower and quasiSober_of_noetherian, the latter
  applying Mathlib's NoetherianSpace.exists_finite_set_isClosed_irreducible.
- Proposition 3.3 uses Theorems.FiniteLowerTransfers for t1Space_of_t0Space,
  exists_greatest, dSpace_iff, scott_of_discrete. Theorems.FiniteLowerCore
  supplies the TDSpace instance, specLE_iff, not_dSpace (the family of
  all nonempty finite subsets), isScottOpenSpec_hit, discrete_of_scott
  and not_baireSpace. Theorems.FiniteLowerIrreducible supplies soberSpace_iff.
- Section 4 is Spaces.QueryCylinderWords, namespace QueryCylinder.
  Point has Countable and Infinite instances. There are finitely many
  points at each bounded depth by shallow_finite. label_surjective,
  state, failed, local_state and local_test implement the finite recursion.
  root_supp, supp_nonempty, supp_sub, supp_word and closed_supp prove
  the support assertions. Lemma 4.1 is deep_word. The basis is basis
  and open_basic with T1Space and SecondCountableTopology instances.
  Lemma 4.2 is patch, wayBelow_basic and the CoreCompactSpace instance.
- Section 5 is Spaces.QueryCylinder. The code is exists_code, with
  Codes.test_iff. Monotonicity in the threshold occurs inside Codes.high.
  Lemma 5.1 is Codes.not_subset_state plus state_sub, mem_state and Codes.exits.
  Lemma 5.2 is Codes.above_root and Codes.high. The rest of the proof
  uses Cut.region, avoid_late, Codes.open_region, Codes.higher, Codes.cover,
  Cut.mono, directed_hits, Codes.misses, not_compact_nhds. The conclusion
  is exists_counterexample and the concrete facts from sections 2–4.
- Section 6 is Spaces.QueryCylinderVariants, QueryCylinder.exists_variants,
  checked for four arbitrary propositions, in order countability,
  T_D, compactness and Baire. The starting signs are not_compactSpace,
  not_locallyCompactSpace, not_dSpace, not_scottTopologySpace,
  not_baireSpace. The proof uses the sum, ClosedExtension (greatest
  point) and OpenExtension (least point) laws of
  Theorems.DomainTheoryOperatorTransfers and Operators.SparseTwin001.
  The real line summand uses its Hausdorff and locally compact properties
  and the chain uses NatTopScottSpace in Spaces.DomainTheorySpaces.
  The unbounded-family argument at the new top also appears in
  OpenProblems/Resolved/DomainProfiles, not_scottTopology_te.
  The three exact problem statements are proved by
  OpenProblems.Solutions.QueryProfiles.op6138, op6134 and op6088 in
  OpenProblems.Resolved.QueryCylinder, along with the nine consequences.
- The closing remark (version 2.1.0). Version 2.0.0 called TBE-OP-6162 to
  6165 open. They are settled by OpenProblems.Solutions.LiftHulls.op6162,
  op6163, op6164 and op6165, and the space with no compact neighbourhoods is
  the one in LiftHull.no_compact_neighbourhood. The countable and
  first-countable exclusions are the two locallyCompactSpace_of_dSpace
  theorems named in the first item. The Scott case is
  CoherentScott.locallyCompactSpace. Version 2.0.0 also said that the paper
  settles all second-countable non-d-spaces. It treats only those without the
  Scott topology. TBE-OP-6098, 6099, 6104 and 6105 concern the others. The
  rest of the mathematical text is unchanged.

## Sources and production

OpenAlex keyword combinations covered core-compactness, coherence and
local compactness, lower Vietoris topology and finite subsets, and Hoare
and Smyth powerspaces. Crossref confirmed bibliographic details for
Hofmann and Lawson (1978) and Fritz, Perrone and Rezagholi (2021).
The text of Lyu and Jia, arXiv:1907.04715v1 Theorem 3.1, gives the
upper powerspace comparison. The opening sections and abstracts of
arXiv:2610.22033, 2612.09535 and 2612.04077 were inspected. Only the
first two are cited. TBE-J-00068 and the Adaptive solution to
TBE-OP-11103 are the direct predecessors. The latter proof and the
compactness and Baire reductions were directed by Evgenii Pavlov,
respectively using GPT-6 and Gemini 4 Neon. The present counterexample
and extension and hyperspace arguments were directed by David R.
MacIver using GPT-6.

The manuscript compiled with three local pdflatex passes, seven pages
without box warnings or undefined references. Independent reading and
release are owned by the coordinating session.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The entry on version 2.1.0 was written by Claude (Anthropic's AI model) working under his direction.
