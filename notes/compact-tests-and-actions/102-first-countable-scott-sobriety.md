# Claim map for TBE-J-00102

Names below have prefix TopologyByExample unless attributed to Mathlib.
The paper uses the specialization order throughout, with x ≤ y when x
belongs to the closure of {y}. Directed sets in the paper are nonempty.
Lean's DirectedOn supplies only the pairwise condition, so nonemptiness
is checked separately wherever a supremum is taken.

## Mathematical correspondence

- The abstract, summary and opening of the web essay state Theorems 1.1
  and 1.2 and describe their proofs. The essay's passage from two points
  to directedness and sobriety is the proof of FirstScott.soberSpace.
  The compact sets there are the intersections with A from
  FirstScott.meets_opens. The column argument is FirstScott.rows,
  private greatest and FirstScott.increasing.
- Section 1 uses SpecLE, specLE_iff_forall_isOpen, SpecLE.antisymm,
  mem_saturation_iff, isSaturated_iff_forall_specLE,
  isCompact_saturation_singleton, IsCompact.saturation, CoherentSpace,
  DSpace, ScottTopologySpace, IsScottOpenSpec, SoberSpace,
  WayBelowOpen and CoreCompactSpace in Theorems.DomainTheoryProperties.
  The order-theoretic convention is justified by
  OpenProblems.Solutions.ScottBridge.specLE_iff_le, t0Space,
  directedOn_specLE_iff, isSpecLUB_iff and scottTopologySpace in
  Theorems.ScottBridge. For a dcpo in its specialization order with
  the Scott topology, the closure condition in DSpace follows directly,
  as proved in private dSpace_of_isSpecDcpo_of_scott in
  Theorems.SparseTwin047. The main results are expressed directly on
  ScottTopologySpace and DSpace. All hold in an arbitrary universe.
- Section 2, equation (1), is SecondScott.survivors in
  Theorems.ScottRanks. SecondScott.extend and survivors_antitone
  give extension and monotonicity. OmegaOne.mk, bddAbove_of_countable,
  enumIio_lt and exists_enumIio_eq in Spaces.OmegaOne give the ordinal
  facts used in Sections 2 and 4.
- Lemma 2.1 is FirstScott.rows in Theorems.FirstScottFusion. The
  private tests uses the upper cone and the complements of a countable
  neighborhood base. One may take interiors for open neighborhoods.
  Stage stores the candidate rows indexed by OmegaOne and allowed
  sets in each column. The finite tuple of indices has countable
  range, so cofinal_colour applies in next_stage. A recorded term is
  the entry of the candidate of rank zero. The accumulated restrictions
  decrease through the recursion. A cluster point cannot satisfy (b)
  by Mathlib's mapClusterPt_iff_frequently. This lemma needs neither
  coherence nor the directed completeness assumption.
- Section 3 uses Mathlib's Ultrafilter.clusterPt_iff,
  clusterPt_iff_forall_mem_closure, isClosed_setOfPred_clusterPt,
  isCompact_iff_ultrafilter_le_nhds', Ultrafilter.of_le and
  Ultrafilter.mem_map. The supremum of a nonempty directed closed
  limit set is in the set by DSpace.exists_lub_and_mem_closure,
  as used in both proofs of the limit argument below.
- Lemma 3.1 is CoherentFirstLocal.directed_limits in
  Theorems.LeafBundle008. The private avoid and avoid_compact handle
  the finite subcover and the closed member disjoint from the compact
  set. The private diagonal chooses the sequence. In directed_limits
  the two compact sets formed from the convergent sequence use
  Mathlib's Filter.Tendsto.isCompact_insert_range and compact saturation.
  The cluster point argument uses IsCompact.exists_mapClusterPt.
  The paper assumes nonempty limits because it uses a nonempty
  convention for directedness.
- Lemma 3.2 is the private greatest in Theorems.FirstScottFusion.
  Its hypothesis holds eventually along atTop, so a column need only
  satisfy the alternatives starting at its index. In the internal case
  T is precisely the subset of limits whose upper cones belong to the
  image ultrafilter. The proof shows T belongs to that ultrafilter,
  is directed, and has supremum in D above every member of D.
  In the external case directed_limits applies.
- Proposition 3.3 is FirstScott.increasing in the same module. The
  free ultrafilter on the rows is Ultrafilter.of atTop. The conclusion
  is membership in the intersection of saturation and closure. The
  hypotheses do not ask that the compact sets be saturated. Passing
  from one column to the next uses the same ultrafilter and upward
  closure of open sets.
- Lemma 4.1 is private SecondScott.lower_bound in Theorems.ScottRanks.
  Its key open-set argument is private CountableScott.isOpen_avoid for
  CountableScott.avoid in Theorems.SparseTwin047. The output has
  arbitrarily late indices, which for naturals is the assertion of
  infinitely many indices.
- Theorem 1.1 is FirstScott.nonempty_inter in
  Theorems.FirstScottSobriety. Its relative interior hypothesis is
  expressed by open U with U ∩ A ⊆ K i and K (i+1) ⊆ U, in addition
  to all K i ⊆ A. It applies SecondScott.survivors_nonempty with
  both sequences equal to K and uses reflexivity in the open-set
  condition. After FirstScott.increasing, the last supremum lies in
  A by closedness and in every V i by saturation at i+1. Local and
  core-compactness are both absent.
- Proposition 5.1 is FirstScott.meets_opens in the same module.
  Its nonempty compact subsets of A are B i ∩ A, with B i compact,
  interior meeting A, and B (i+1) contained in the preceding interior
  and the next open. Mathlib's LocallyCompactSpace gives a compact
  neighborhood inside any prescribed neighborhood.
- Lemma 5.2 is CoherentFirstLocal.locallyCompactSpace_of_dSpace in
  Theorems.LeafBundle008, including its proof that the intersection
  of the open sets in question is compact. The interpolation proof is
  CoreCompactSpace.interpolate with wayBelowOpen_biUnion in
  Theorems.DomainTheoryCore. This implication needs no Scott topology.
- Theorem 1.2 is FirstScott.soberSpace and
  FirstScott.soberSpace_of_coreCompact in Theorems.FirstScottSobriety.
  The former proves directedness using the intersections of interiors
  of basis neighborhoods. The latter supplies local compactness using
  Lemma 5.2. Uniqueness is part of the T₀ and generic point formulation
  of SoberSpace, or follows directly from SpecLE.antisymm.
- Section 5.1 distinguishes He's question from the four coherent
  variants. In OpenProblems.Resolved.FirstScott, the declarations
  OpenProblems.Solutions.FirstScott.not_op6122, not_op6123,
  not_op6128 and not_op6129 establish the exact four negations in
  OpenProblems.DomainProfiles. They invoke FirstScott.soberSpace
  directly.
- Theorem 5.3 (version 2.1.0) states two later results with links to
  their proofs. Part (i) is FirstCountableScott.soberSpace in
  Theorems.FirstCountableScottSobriety. It assumes first countability,
  local compactness, ScottTopologySpace and DSpace. Part (ii) is
  CoherentScott.locallyCompactSpace in Theorems.CoherentLocalScottCompact
  and CoherentScott.soberSpace in Theorems.CoherentLocalScottSobriety.
  Both assume CoherentSpace, CoreCompactSpace, ScottTopologySpace and
  DSpace. The increasing sequence described after the theorem is
  FirstCountableScott.exists_chain, and the Baire property of X and its
  closed subspaces is baireSpace and baireSpace_of_isClosed there.
  The four noncoherent profiles are
  OpenProblems.Resolved.FirstCountableScottProfiles.not_6120, not_6121,
  not_6126 and not_6127.
- The two remarks that hypotheses cannot be omitted after Theorem 5.3
  rest on the cited examples of Chen and He. The library has variants of
  both, Spaces.ChenDcpo and Spaces.HeDcpo.
- The hypotheses of Theorem 1.1 hold outside the scope of Theorem 5.3.
  OpenProblems.Resolved.ScottLayerProfiles.secondCountable gives a
  first-countable coherent Scott dcpo that is not core-compact.

## Literature and provenance

The search on 20 December 2026 included OpenAlex queries combining
“first countable”, “coherent”, “dcpo” and “sober”, combining “Scott
topology”, “coherent”, “compact” and “first-countable”, and combining
“compact saturated sets”, “directed”, “ultrafilter”, “coherent” and
“sober”. Additional searches used “locally compact dcpo” with He and
2026, and “Scott topology” with “locally compact dcpo” for recent
papers. A further ordinal-specific query was rate-limited. The search
is incomplete. No priority inference is drawn from it.

- Xu and Zhao, arXiv:2005.00539v1, Question 3.14, asks the local
  compactness question. Crossref gives Topology and its Applications
  301 (2021), 107540. The paper uses the preprint numbering.
- He, arXiv:2612.04077v1, Theorems 4.3 and 4.4, Proposition 4.5 and
  Problem 4.6, gives the counterexample and the first-countable
  question. This is attributed background throughout.
- He and Zhang, arXiv:2610.17759v1, Lemma 4.1, Theorem 4.13 and
  its Claims 2–3 and 6–7 provide the lower bound argument, the
  countable ordinal method and the comparison with the analytic
  relation. The lower bound here uses K compact inside U. The rank
  here uses all of K i and extensions to arbitrarily late sets.
  Sections 2–4 prove all the required steps internally.
- He, arXiv:2611.25901v2, definition of meet-continuity, Corollary
  5.13 and Theorem 5.15, and Chen, arXiv:2610.22033v1, Theorem 6.4,
  provide the attributed comparisons in Section 1.
- Goubault-Larrecq, arXiv:2211.10400v3, Lemmas 3.2 and 3.4, provides
  background on limits and greatest limits. We use no weak Hausdorff
  hypothesis from that paper.
- TBE-J-00068 v1.0.1, Sections 4 and 6, supplies the earlier arguments
  for Lemmas 3.1 and 5.2 and the two noncompact questions.
  TBE-J-00095 v1.0.0, Section 4, treats a more general sequence
  argument and is cited for context.

GPT-6 wrote the paper and the finite chain selection, greatest limit,
nested intersection, sobriety and profile proofs. The earlier ordinal
library was written by Claude, the Scott rank and first-countable
coherence proofs by OpenAI models and core-compactness infrastructure
by Google models, with versions unrecorded. David R. MacIver directed
the work. The routine comparison between two formulations of Scott
topology in Theorems.ScottBridge was previously formalized by Claude
under the direction of Lucas Wiman. These statements are checked
for terminology and are independent of the main proof imports.

## Local checks

The promoted modules Theorems.FirstScottSobriety,
OpenProblems.Resolved.FirstScott and Theorems.ScottBridge were imported
by the fixed catalogue checker. It passed all 39 checks. These comprise
the 22 public declarations in the manifest, five ScottBridge declarations,
the four negations against the exact problem names, and explicit types
for Theorem 1.1, both parts of Theorem 1.2, Lemmas 2.1, 3.1 and 5.2 and
Propositions 3.3 and 5.1. The private steps listed above are read in
the checked proofs. The journal metadata loader accepted the manifest.
Three pdflatex runs produced five pages with no final warnings or box
issues. All five rendered pages were inspected. Independent review, site
integration and release remain with the coordinating session.

## Revision 2.1.0

Version 2.0.0 said that He's Problem 4.6 was open. It is answered
affirmatively by FirstCountableScott.soberSpace. The revision corrects
this and adds Theorem 5.3. The statements and proofs of the earlier
results are unchanged.

This note was written by Codex (OpenAI's AI model) and revised by Claude (Anthropic's AI model),
both working under the direction of David R. MacIver.
