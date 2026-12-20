# 74. Literature audit before drafting

Checked the Caruvana publications list (ccaruvana/ccaruvana.github.io researchPubs.html), the archived math.GN abstract of arXiv 2403.19789 from 2024-03-31 and the references and proofs in π-Base P159, P187, T381, T473, T474. Caruvana and Holshouser, Topology Proceedings 56 (2020) pp. 25–55, Theorem 3.22 is indexed at T381 for the Markov implication under separation assumptions. Caruvana, Clontz and Holshouser report on these comparisons and separation axioms. The index identifies Gruenhage’s game, DOI 10.1016/0016-660X(76)90024-6. Engelking, General Topology (1989), exercise 3.1.E(b) on p. 134 is the indexed terminology (there for Hausdorff spaces). Searches in the reference index and via GitHub for hemicompact, k-Menger, k-Rothberger, pointwise countable type, filter games, W-spaces, countable outer character. These sources include metadata and summaries. The original articles were not all available for direct inspection. No priority claim. Checked the definition of Čech completeness and its Gδ characterisation in CompleteProperties. Read the proofs of NetworkHemicompact, WCompactCovers, LeafBundle025, PointGames, CoverPairs, CompactPieceSelection, ForbiddenTriples/Games, CrossFan and the new files.

## Claim map

* Game conventions in §§1,4 use CoverGames.Legal, Wins, Memory and CanHitCompact in CompactFilterGame. Compact spaces have no proper k-cover by applying coverage to univ. The improper filter has the empty compact member and the constant empty move. Point version in weaklyLocallyCompact_iff_canHitCompact.
* Lemma 2.1 uses WCompactCovers.legal_of_escapes (via IsCompact.saturation) and countable_escapes with Wins.countable. Lemma 2.2 uses compact_blocks and compact_bound_of_eventually_subset in NetworkHemicompact.
* Theorem 1.1 uses the simultaneous countable construction trace_intersections, the virtual play WSpace.play and the enumeration and contradiction canHitCompact_iff, all in CompactFilterGame or its imports.
* Proposition 4.1 uses ForbiddenTriples.Games k1_1 and k1_2, including escaping_cover for the intersection of all responses, wrapped by hemicompact_iff_markovKRothberger.
* Theorem 4.2 uses kMenger_iff_lindelof_weaklyLocallyCompact, kMenger_iff_hemicompact, wins_of_hemicompact and wins_iff_hemicompact in PointwiseCountableType. Finite unions are in ForbiddenTriples.Games.lindelof_of_subcover, the compact cofinality step in sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace and CompactTests.weak_sigma_hemi.
* Corollary 4.3 uses both canHitCompact_of_… lemmas, pointwiseCountableType_of_firstCountable and pointwiseCountableType_of_cechComplete in PointwiseCountableType and the four class-specific equivalences there. The nested neighbourhood construction is SatA.exists_outer_base_of_isGδ in LeafBundle025, applied with CechCompleteSpace.isGδ_range. Open neighbourhoods refine all neighbourhoods by mem_nhdsSet_iff_exists.
* Proposition 5.1 uses labels, labels_eq and strategicK_of_compactPieces in CompactPieceSelection. Example 5.2 uses Spaces.CrossFan, including the topology and T1 instance, seqClosure_of_spine, instFrechetUrysohnSpace, not_t2Space, no_matching, exists_finite_cover and t2Space_of_isCountablyCompact. CompactPieceSelection supplies piece_compact, cofinal, exceptions, strategicKRothberger and not_hemicompact. PointwiseCountableType supplies not_markovKRothberger and exists_not_canHitCompact.
* The abstract and web article use the same statements and omit the generality of the filter and piece arguments in their examples. The general theorem pages directly use canHitCompact_iff, wins_iff_hemicompact and pointwiseCountableType_kMenger_iff. The three implications use the forward directions of the three named equivalences.

## Independent review and revisions

The independent reader checked the 24 declarations in the draft,
the proof steps, six theorem pages and five typeset pages. The abstract
now includes the k-Menger assumption in the countable reduction itself.
The game allows the player to choose the target before play. The essay
states the equivalence at x directly. The fan proof bounds the grid
inside a union of rows and columns. We credited the supporting proofs
of compactness, outer bases and saturation and added explicit links to
the fan topology, two instances and the outer base lemma. Crossref
subsequently confirmed Gruenhage's bibliographic data under DOI
10.1016/0016-660X(76)90024-6.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
