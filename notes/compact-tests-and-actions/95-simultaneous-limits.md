# TBE-J-00095 claim map

All unqualified declarations are in TopologyByExample. The four modules in
Theorems named CoherentLimits, CoherentLimitsSelection, CoherentLimitsSeparation
and CoherentLimitsExamples passed their targeted builds. The following pointers cover the body,
the summary, the abstract and the web essay.

- Conventions. DomainTheoryProperties gives specLE_iff_forall_isOpen,
  mem_saturation_iff, isSaturated_iff_forall_specLE, IsCompact.saturation,
  isCompact_saturation_singleton and the domain-theory classes. Mathlib
  clusterPt_iff_forall_mem_closure, Ultrafilter.clusterPt_iff,
  isClosed_setOfPred_clusterPt, isClosed_iff_ultrafilter,
  isCompact_iff_ultrafilter_le_nhds' and Filter.mem_iff_ultrafilter supply
  the filter facts used throughout.
- 2.1. upperPairs, KeimelLawsonSpace, keimelLawsonSpace_iff. The proof of
  the equivalence uses the open rectangle observation in both directions.
- 2.2 and opening compactness argument. DirectedUltrafilterLimits,
  DirectedUltrafilterLimits.coherentSpace,
  DirectedUltrafilterLimits.keimelLawsonSpace,
  KeimelLawsonSpace.directedUltrafilterLimits,
  exists_closed_mem_disjoint_of_no_clusterPt, directedUltrafilterLimits_iff.
- 2.3. DirectedUltrafilterLimits.pi,
  directedUltrafilterLimits_of_continuous_upperBound.
- 2.4. FiniteLower.hit, generators, cont_join, upward and
  directedUltrafilterLimits in the FiniteLower namespace. FiniteLower
  also already carries a CoherentSpace instance.
- 2.5. KeimelLawsonSpace.directedOn, KeimelLawsonSpace.soberSpace,
  DirectedUltrafilterLimits.greatestLimit.
- 3.1. isClosed_preimage_upperPairs. Source locally compact without
  separation. The single map to X × X is equivalent to two continuous
  coordinates via Mathlib Continuous.prodMk, Continuous.fst, Continuous.snd.
- 3.2. keimelLawsonSpace_of_compactlyGenerated_sq,
  coherentSpace_pi_of_compactlyGenerated_sq (uses directedUltrafilterLimits_iff
  on each factor), dSpace_of_wellFilteredSpace,
  soberSpace_of_compactlyGenerated_sq.
- 4.1–4.2. SimultaneousDiagonal, simultaneousDiagonal_of_frechet_prod,
  simultaneousDiagonal_of_frechet_cube and frechet_sq_of_frechet_cube. The
  finite union of closures argument is the eventually_all_finite step.
- 4.3. Private simultaneous_seq and SimultaneousDiagonal.escape, including
  the recursive rows via WSpace.play and the eventual avoidance conclusion.
- 4.4. SimultaneousDiagonal.directed_limits, isPreirreducible_limits and
  directedUltrafilterLimits in the same namespace. Nonempty plus
  preirreducibility gives irreducibility by definition.
- 5.1. CoreCompactSpace.interpolate in DomainTheoryCore,
  CoherentFirstLocal.avoid in LeafBundle008 (private) and
  locallyCompactSpace_of_greatest_external_limit.
- 5.2. SimultaneousDiagonal.locallyCompactSpace and
  locallyCompactSpace_of_frechet_cube.
- 5.3. specLE_of_mem_interior_clusterPts,
  SimultaneousDiagonal.isClosed_upperPairs_closure.
- 5.4. SimultaneousDiagonal.upperBound, SimultaneousDiagonal.r1Space
  and SimultaneousDiagonal.t2Space, all using a Fréchet square and
  the simultaneous diagonal hypothesis.
- 5.5. SimultaneousDiagonal.keimelLawsonSpace_of_conditional_joins.
- 6.1. WSpace.prod, WSpace.frechet, WSpace.frechet_cube,
  locallyCompactSpace_of_coherent_coreCompact_dSpace_wSpace,
  r1Space_of_semiregular_coherent_wSpace.
- 6.2. CofiniteReal.simultaneous_limits includes the free ultrafilter obtained
  from the cofinite filter. See also WSpace.cofinite and WSpace.cofinite_nhds,
  CofiniteReal.nonempty_inter, CofiniteReal.not_firstCountableTopology,
  CofiniteReal.not_t2Space, CofiniteTopology.dense_of_infinite and
  coherentSpace_of_noetherianSpace. The T₁ consequence also follows as the
  compiled specialization in CofiniteReal.simultaneous_limits.
- Closing discussion of Section 6 (version 2.1.0). Version 2.0.0 called
  TBE-OP-6162 to 6165 open. They were posed in TBE-J-00068 and settled in
  TBE-J-00101, by OpenProblems.Solutions.LiftHulls.op6162, op6163, op6164 and
  op6165. The space with no compact neighbourhoods is the one in
  LiftHull.no_compact_neighbourhood. The failure of the Fréchet cube is the
  contrapositive of locallyCompactSpace_of_frechet_cube with
  dSpace_of_t1Space, and WSpace.frechet_cube excludes W-spaces. The
  first-countable case is CoherentFirstLocal.locallyCompactSpace_of_dSpace.
  Apart from the matching sentence in the introduction, the mathematical text
  is unchanged.

Literature checked through OpenAlex, Crossref and arXiv on 20 December 2026.
The closest overlap is Jean Goubault-Larrecq, On weakly Hausdorff spaces and
locally strongly sober spaces (arXiv:2211.10400v3, Definition 2.1, Lemma 3.4,
Theorem 3.5). His proof already obtains directedness on the way to the
supremum conclusion. Zhengmao He, arXiv:2609.27775v1, Theorem 4.1 proves
sobriety with a sequential square under countable well-filteredness,
coherence and the d axiom. The author read both passages and checked
bibliographic metadata for Keimel–Lawson 2005 and Gruenhage 1976 through
Crossref. Additional searches covered strong Fréchet products, Scott
sobriety and countability, including the abstracts and problem statements of
arXiv:2612.04077, 2610.22033, 2610.17759 and 2611.25901. These last papers
are background for unresolved cases, not proof dependencies.

Targeted pdflatex with the project preamble ran three passes, seven pages,
no unresolved references or box warnings. The preamble produced the standard
empty-anchor warning at JournalFootnote. This was a draft build only.

This map was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The entry on version 2.1.0 was written by Claude (Anthropic's AI model) working under his direction.
