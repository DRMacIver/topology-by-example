# A space with one nonisolated point and its differences

## Informal argument before extraction

Evgenii Pavlov's construction in #1143 uses two families L and R of subsets of E. Their opposite intersections are finite, each countable subset of E fits inside some Lᵢ ∪ Rᵢ, and no pair S,T covers E with S meeting every Rᵢ finitely and T meeting every Lᵢ finitely. Wedge two discrete copies of E at an extra point p. Test neighbourhoods at p by cofinite convergence along Rᵢ on the left and Lᵢ on the right. All other points are isolated. The space is normal T₁ and Fréchet by the original proofs.

More generally let e embed this wedge in a space M. Suppose F from the square of the wedge into a space Z is continuous at (p,p), with value z there. Require continuous operations on M × Z which, given e of one coordinate and the value of F on the matched pair, recover e of the other coordinate. At z let both return the original input. No separation assumption on either M or Z is needed. The gap puts z in the closure of all the matched values. For a fixed d, z misses the closure of the singleton value. Indeed applying the recovery map with first input fixed at e(left d) would otherwise put that point in the closure of e(right d), contrary to the embedding and the T₁ axiom. A countable subset of the values lifts to countably many labels. At the stage covering those labels, in each half one coordinate converges cofinitely to p and the other avoids a neighbourhood of p. Continuity of recovery at (e(p),z) excludes all but finitely many values from a neighbourhood of z. The singleton argument removes the exceptions. Hence Z cannot be countably tight. For the square take F to be the identity, with recovery by projections (only the value at e(p) needs to be fixed for the cofinite argument, and singletons are closed). For groups take F(x,y)=e(x)⁻¹e(y), and recover by multiplication on the right by F or its inverse.

The final recovery theorem weakens this exploratory hypothesis. It uses continuity only at the marked input and imposes the singleton condition separately, so the projection argument applies directly.

A separable subspace has countably many labels, because every isolated point must belong to the dense set. At a stage covering all these labels delete the left Lᵢ and the right Rᵢ. The remaining clopen part of the subspace has cofinite neighbourhoods at p by the two convergence tests. Its complements of finite sets, together with the isolated singletons of the subspace, give a countable base. Regularity and the Urysohn metrization theorem finish.

## Literature and credit

Checked the original submissions, all twelve award declarations, the source questions in the catalogue, and Journals 17 and 42. The original construction, its proofs and the twelve solutions were directed by Evgenii Pavlov using GPT-6. The coherent maps already appear in the ordinal library. A zbMATH Open search by title for tightness and group, sequential groups, gaps in 54A, Fréchet group embeddings and the exact title of Hrušák and Shibakov's survey located the survey (Zbl 1537.22001), the 2024 paper on the invariant ideal axiom and work on countable sequential groups. This search cannot establish priority.

## Literature follow-up and verification

OpenAlex searches for “group of countable tightness” with embedding, “sequential group” with embed and Fréchet, squares and tightness of Fréchet spaces, coherence and finite-to-one functions, and the survey authors with non-embeddability supplemented the title search. Records included work on locally minimal and sequential groups, products and stronger Fréchet properties. I checked the bibliographical data of Gerlits and Nagy (Zbl 0521.54011), Moore (1107.03056) and the survey (1537.22001). The locators and attributions of the individual questions follow the source index and catalogue statements. I have not read every primary source in full. The first-countable questions are the linked variants 11240 and 11241. Neither is a claimed consequence. I checked the existing article on squares (17) for context and the distinction between the printed question and the strengthened variants in Article 42. Claude supplied the earlier OmegaOne construction and Gemini the supporting CompactHausdorffCore result, under David R. MacIver. Their exact versions were not recorded.

## Claim map

Names without a module prefix are in FrechetGap. The companion pages below each name their own result. The first three gap conditions in the pages are the abstract conditions in IsGap.

* Theorem 1.1 and the web essay use CoherentGapWedge.isGap (namespace FrechetGap), no_embedding, square and GapProfiles (isolated_iff, profile). The example has two distinct copies indexed by a set and a separate tip. The normality and Fréchet assertions are the instances in Spaces/GapWedge. The separation implication and first countability argument use the instances for normal T₁ spaces and products with countable bases at points in profile. Journal 17 supplies the explicitly attributed contrast.
* Section 2 uses Test.mono, Test.inter, isolated and the T1Space, NormalSpace and FrechetUrysohnSpace instances. Test.seq selects an injective sequence in a failed test. Test.converges is the cofinite formulation. left_closed and right_closed cross the two indices. IsGap.adherent specialised to the identity gives the closure of the matched pairs. IsGap.nonisolated excludes an open singleton tip. GapSeparable (countable_subspace, stage_neighbourhood, secondCountable_subspace, IsGap.metrizable_subspace) constructs exactly the indicated countable base and uses Urysohn metrization.
* Section 3 uses IsGap.adherent and IsGap.obstruction. In the source the countable subset is extracted by countable tightness. The argument from the choice of labels through the final two cases works for any given countable subset with the indicated adherence. The two applications of avoids in GapRecovery use continuity only at the distinguished pair. The exceptional set is removed by finitely many open complements. The lemma avoids_singleton is used for the group case. The two choices of operations, embeddings and values are IsGap.square and IsGap.no_embedding in GapObstruction.
* Section 4 uses Spaces/OmegaOne, in particular enumIdx_le, le_enumIio_enumIdx, coherentSeq_of_lt, coherentSeq_spec and its two projections. The finite sublevel induction discards the possible endpoint and the bounded set of earlier values, and the coherence induction also discards the smaller earlier disagreements. CoherentGap uses bddAbove_of_countable in cover and finite_of_segments. The graph argument is cross and the two projection arguments are gap. The conjunction and the applications are in CoherentGapWedge.
* Section 5 uses ClosedByFilters.countablyTight, countablyTight_of_filter and isClosed_of_filter_limits in FilterTightness, CompactHausdorff.sequential_countablyTight and GapProfiles.filter_obstruction. For the second filter only properness is needed. The free ultrafilter of a fixed test refines the tail filter by the definition of the remainder and Nat.cofinite_eq_atTop. GapCorollaries.op2389 uses one such filter, whereas the new theorem permits two arbitrary filters satisfying the indicated conditions.
* The twelve applications use OpenProblems.Resolved.FrechetGap.op followed by the corresponding number. The adapters FrechetGap, GapCorollaries and GapTightness retain all original names. For 3310 the original proof rules out discreteness by embedding discrete sets into discrete permutation groups and then uses the finite-closure argument. Here nonisolation follows directly from the matched pairs. The positive lower bound for tightness uses the same argument with finite sets closed, and the upper bound follows by sequentiality. For 2803 the abstract free abelian group is exhibited by its universal property. For 1449 the additive group is viewed multiplicatively. Fourteen problem links include the two remaining questions.

All eight library modules and the three solution modules built and passed individual lints. The compiled type export includes all 54 manifest entries. The first integrated TeX build passed. The catalogue checked all 54 declarations, including the ten theorem pages, without failures. No release PDF has been made at this stage.

## Companion pages

- coherent-finite-to-one-functions
- coherent-graph-gap
- gap-wedge-small-subspaces
- gap-wedge-paired-test
- gap-wedge-group-obstruction
- gap-wedge-square
- coherent-gap-example
- frechet-no-countably-tight-group
- filter-tests-countable-tightness
- coherent-gap-filter-obstruction

## Independent review

Checked the 54 public declarations, the ten companion pages and the two follow-up questions. The independent reader verified Example 39 and Question 20 of Hrušák and Shibakov, and the questions in Comfort's chapter. Example 39 already implies the five sequential-group consequences 3292, 2857, 2381, 2803 and 3242. Its unconditional example is nonnormal. The revised paper describes the overlap, distinguishes the conditional example from the two ZFC questions and credits Comfort's actual formulations without inferring co-proposers from the chapter. Clarified ambient limits and isolated points in the theorem statements.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
