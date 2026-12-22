# Strong Choquet and the two covering games, article 73

## Source and literature checks before drafting

* Read the proofs of AdaptiveSelections, ChoquetSelectionRegions, ChoquetWinningStrategies, ParacompactStrategy, ChoquetPairs and PointGames, and the paracompactness and metacompactness implications. The two principal merged changes are David R. MacIver-directed Codex commits 76277d29f and c846dcd80. The surrounding notes on adaptive selection and countable metacompactness are in notes/cube-shattering. There is no named open-problem resolution in the commission.
* Searched the indexed claims in notes/literature-index and notes/reference-index for C-scatteredness, compact-scattered, Menger, Rothberger, strong Choquet, Telgársky, Pawlikowski and products, and checked the linked topic in the open problems catalogue (4368 uses C-scatteredness in a separate problem about normal sigma-products). The Encyclopedia of General Topology entries on pp. 65, 351, 253–254, 439 and 441 give leads on the terminology and the Hurewicz and Pawlikowski first-player game theorems. Open Problems in Topology II p. 74 Theorem 24 likewise indexes Pawlikowski. π-Base T000317 points to L. Yengulalp on scattered spaces and the strong Choquet game, and the locally available π-Base bibliography T000724 concerns paracompact dispersed spaces. No reference copy is present. Original manuscripts are unchecked at this stage.
* Direct arXiv (2403.19789), OpenAlex and Crossref queries failed with proxy 403, also after approved sandbox escalation. These searches cannot justify any priority claim. Check again if access improves. The literature citations and note should distinguish indexed reports from first-hand reading. A self-contained proof avoids depending on the cited statements.
* Existing IsCScatteredSpace at OpenProblems/RecentProgress3Part2.lean:647 is a statement-local abbreviation. Mirror its exact definition with a general-purpose declaration in the main theory. No imports from OpenProblems.

## Informal proof before formalisation

Call a family of sets admissible for X when every nonempty closed A has an open W meeting A with W ∩ A contained in some member K of the family. Equivalently assign an ordinal r(x), an open neighbourhood W(x), and a member K(x), so all y in W(x) of rank at least r(x) belong to K(x). Indeed let Φ(B) be the union of open W contained in B ∪ K for some family member K. Start with B_0 empty, B_α = union_{β<α} Φ(B_β). The least fixed point of this monotone operation is open and must be X by admissibility applied to its closed complement. Take r(x) least with x in Φ(B_r(x)). The converse follows at a point of minimum rank in A. No closure properties of the family are needed.

If X is regular and the K's are countably compact, TWO answers a marked neighbourhood U at x with a closed neighbourhood inside U ∩ W(x). All marks after one of minimum rank fall in its K. The sequence therefore has a cluster point in K. Each closed response contains a tail of the sequence, hence its cluster point, which wins. This works for countably compact K even when its closure is larger and K is not closed. If each K consists of topologically indistinguishable points, the response U ∩ W(x) suffices without regularity. A mark of least rank belongs to every earlier move by nesting and to every later move by indistinguishability.

In a strongly Choquet space with the given selection principle, the adaptive-cover argument puts a nonempty relatively open B of each nonempty A in the closure of a permitted response for each ambient open cover. For finite responses in a paracompact space the closure of B is compact by local finite refinement. For one response some p has B in the closure of every neighbourhood of p, since otherwise a contrary cover exists. Under R₁ every point in B is then indistinguishable from p. The resulting isolation-up-to-indistinguishability property holds for all A iff the Kolmogorov quotient is scattered, by pulling back a relative isolating neighbourhood or pushing it forward under the open quotient map. Under T₀ it says precisely that X is scattered.

For the converse use the countably metacompact Lindelöf strategy assembly. A relatively open part with compact closure or with indistinguishable points is covered in one inning. A regular Lindelöf space is paracompact, hence countably metacompact. Thus strong Choquet plus Menger iff Lindelöf plus C-scattered in regular spaces (no T₁ assumed). Strong Choquet plus Rothberger iff Lindelöf plus scattered Kolmogorov quotient under R₁ and countable metacompactness, in particular Lindelöf plus scattered in regular Hausdorff spaces. In each case the strategic version gives another equivalent condition.

## Further research before drafting

GitHub topic and code searches for Menger, Rothberger, Hurewicz, Pawlikowski, strong Choquet, C-scattered, Telgársky, Yengulalp, and Banach–Mazur found the following useful corroboration. I checked the following records directly, not their underlying papers unless stated.

* The archived abstract of M. Scheepers, Selection Principles and Baire spaces, arXiv:0711.1104, dated 2007-11-07 in HeinrichHartmann/arxiv_meta/2007/2007-11-08.json relates determinacy of the ordinary Banach–Mazur game to covering principles in separable metric spaces. The game studied in 73 permits marked points and is different.
* The source-attributed versioned README.md and Topological.lean of google-deepmind/formal-papers-2021 at 44d59df0aa601f2129f6a1eab8d44caedfddbccc, arxiv/2102.12901, give topological corollaries of the lattice method from R. M. Mezabarba's 2021 Pointless proofs of the Menger and Rothberger games for unrestricted and proper covers. The arXiv:2609.28780v2 abstract in ehijano/rss_fetch rss_data/math.GN/2026-09-29_math.GN.xml gives the 2021 publication details and describes the later lattice extension. Read only secondary sources and metadata, and used no code from these sources.
* Archived bibliographies tamnd/wikipedia-math content/markdown/5039/50398478.md (Scheepers diagram) and content/wikitext/5282/52820644.wiki (Rothberger space) credit the game theorems to W. Hurewicz (1926 DOI 10.1007/BF01216792) and J. Pawlikowski (1994 DOI 10.4064/fm-144-3-279-285). Checked these attributions against the Encyclopedia of General Topology and Open Problems in Topology II indices above. π-Base T000642 links an isolated-point consequence for Čech-complete spaces and T000317 credits L. Yengulalp (correct spelling) for the strong Choquet strategy on scattered spaces. T000160 gives DOI 10.1016/j.topol.2015.12.059 for the Peng–Shen games paper. No priority asserted.
* The regular Lindelöf paracompactness proof comes from Paracompactness, written by Claude. Core adaptive and games proofs are by Codex directed by David R. MacIver. The paper credits both sources of supporting proofs.

## Further informal proof

Closed-set induction principle. For a class Q containing the empty set and stable under passage to a closed set covered by a sequence of closed Q sets, call an open U good if all closed subsets contained in it are in Q. A chain of good opens has good union. To see this cover any closed F contained in the union by countably many chain members U_n. The decreasing closed sets F minus the finite initial unions have empty intersection. Countable metacompactness supplies open supersets with empty intersection. Subtract these from F to get a countable cover by closed Q sets. Thus choose a maximal good open. To show it equals X it suffices that for every nonempty closed A there exists an open W meeting A such that any closed F with F ∩ A ⊆ W belongs to Q if all its closed subsets missing A do. Indeed adjoining W to the maximal good open violates maximality when A is its nonempty complement.

Apply to countably coverable subsets for a family of Gδ sets scattering X. Choose W meeting A and K in the family with W ∩ A ⊆ K. Write K as an intersection of open sets. The closed sets obtained by subtracting these opens from F miss A, hence each has a countable cover. Adjoin K. Thus the family has a countable subcover. In the Alster setting each compact set lies in some finite union of Gδ sets, itself Gδ. Countably many such unions give countably many members of the given cover. Applications give σ-compactness when each compact subset is a Gδ, and countability in the scattered case with Gδ points.

A further search on the Alster application found the arXiv:1306.5463 abstract dated June 2013 (HeinrichHartmann/arxiv_meta, 2013/2013-06-28.json). It explicitly attributes strategic Menger implies Alster on regular spaces and strategic Rothberger implies Lindelöfness in the Gδ topology to L. F. Aurichi and R. R. Dias. The cover application in 73 is a direct argument from arbitrary families of Gδ sets, with its regular special case acknowledged as a consequence of their work. The finite-compact-cover convention for Alster agrees definitionally with OpenProblems/QagtPartQ1.lean:741.

## Separation examples, before formal proof

Use the existing theorems on uncountable sets with the cofinite and cocountable topologies, also catalogued in the corresponding family pages. Both topologies are T₁. Every sequence of neighbourhoods has nonempty intersection by counting the complements, giving strong Choquet. A single nonempty choice leaves a countable set whose points can be scheduled for the remaining innings, giving strategic Rothberger. The cofinite example is compact, hence countably metacompact, and has no isolated point since its nonempty opens are infinite. Thus T₁ cannot replace R₁. No nonempty open subset of the cocountable space has compact closure, for every compact subset is finite while the nonempty open subsets are uncountable. This refutes the Menger-to-C-scattering implication for general T₁ spaces. Avoid claiming necessity of regularity or countable metacompactness. No priority claimed. Indexed source checks above on T₁, cofinite and cocountable examples were complemented by reading the family proofs and the formal proofs in PointGames:452–472 and CoverGames:218–286.

## Claim and proof correspondence for review

Names below omit TopologyByExample. Lines in CC refer to ChoquetCharacterization.lean as drafted, now in Theorems. The files cited by their short names are under Theorems unless otherwise noted. Public results also occur in the paper metadata. The letter X ranges over an arbitrary universe, including the empty space unless nonemptiness is specified.

| Prose claim | Checked proof location |
|---|---|
| §1 games, legal responses, full history versus sequences, point covers | CoverGames:52–96, Memory.sees, Size.allows, Kind.target, Covers, Legal and Wins. A point cover may include X, is nonempty, and the empty finite response is legal. A causal map on sequences encodes a strategy. PointGames:276–282, StronglyChoquetSpace.out, uses neighbourhoods, marks and intersection of ONE's moves. No equivalence to another game convention is needed. |
| §1 Lindelöfness, forgetting a strategy and allowing more choices | CoverGames.Wins.selection (CoverGames:194), Wins.finite (198), Wins.countable (205), menger_lindelof (400). The empty space is allowed. |
| §1 definitions | Disconnectedness:85 scatteredSpace_iff_exists_isolated. CC:106 CScattered uses an ambient open set meeting the closed subspace, with compact ambient closure of the intersection. Mathlib's RegularSpace does not require T₁, used via exists_mem_nhds_isClosed_subset. |
| Theorem 1.1 and its proof at the end of §5 | CC:148 choquet_menger_iff, 160 choquet_strategicallyMenger_iff, 305 choquet_rothberger_iff_of_regular, 318 choquet_strategicallyRothberger_iff_of_regular. The Rothberger equivalences assume both regular and T₂. The Menger ones need only regularity. These prove the compositions, with both strategic and selection forms. |
| Lemma 2.1 adaptive play | AdaptiveSelections:139 CoverGames.adaptive_selection with r = .fin and .one, A the countable ambient covers, S arbitrary, initial state fixed. The increasing finite E and monotone rectangle B occur at 149–166. Finitely many intersections hitting each point arbitrarily late use private menger_often at 40; the increasing sequence via tuples and the last-index bound is private consecutive at 53. Matching k+1 indices uses private rothberger_thinning at 93. Clipping all-state functions to g(n+1) in 165–193 gives the same choices as functions on a finite set, and the induction on states is there. |
| Lemma 2.2 relative piece for any nonempty subset, final point possibly outside it | ChoquetSelectionRegions:66 SatE.exists_relative_dense_of_choquet. Countable enumerations are private enumerate_responses at 36, the interior is B, the history update T records the marked move and the final two lines give a contradiction using a point in X. |
| §3 regular Lindelöf implies paracompact | Paracompactness:251 paracompactSpace_of_regularSpace_of_lindelofSpace uses exactly the open sets with earlier closures deleted. |
| Proposition 3.1, paracompact finite-closure argument | ParacompactStrategy:34 SatE.isCompact_of_finite_dense_of_paracompact with C closed, then CC:122 StronglyChoquetSpace.cScattered_of_menger. The formal proof applies precise_refinement_set to the relative cover and uses open sets with finitely many hits just as in the paper. |
| Lemma 3.2, quotient map and extension to all subsets | CC:168 ScatteredBy.exists_piece and 177 scatteredBy_inseparable_iff via SeparationQuotient.isOpenMap_mk, continuous_mk, mk_eq_mk. CC:202 scattered_separationQuotient_iff covers the T₀ reduction. |
| Proposition 3.3, the point whose neighbourhood closures contain the piece | CC:235 StronglyChoquetSpace.scattered_quotient_of_rothberger (the point is hp, then r1_separation). CC:256 StronglyChoquetSpace.scattered_of_rothberger, assuming only T₂, proves the isolated-point consequence. |
| Lemma 4.1 ordinal rank, arbitrary family | CC:39 ScatteredBy and 45 scatteredBy_iff_rank. Its monotone Φ has open least fixed point with empty complement. The transfinite approximation argument is Mathlib SetTheory/Ordinal/FixedPointApproximants, OrdinalApprox.lfpApprox_ord_eq_lfp at 213, with each approximation the supremum of earlier images starting at bottom. No heredity or compactness hypothesis. |
| Proposition 4.2(a), regular and scattered by countably compact sets | CC:88 StronglyChoquetSpace.of_countablyCompact_pieces, 111 CScattered.stronglyChoquet. A minimum-rank mark has a tail inside its chosen K, then Mathlib IsCountablyCompact.seq_clusterPt and IsClosed.mem_of_mapClusterPt for each closed reply. The replies use PointGames:334 StronglyChoquetSpace.tactic. |
| Proposition 4.2(b) | CC:217 StronglyChoquetSpace.of_scattered_quotient. The minimum-rank mark lies in earlier moves by nesting and later moves via Inseparable.nhds_eq. No separation axiom. |
| §5 paracompact implies countably metacompact | Metacompactness:47 metacompactSpace_of_paracompactSpace and :54 countablyMetacompactSpace_of_metacompactSpace. |
| Lemma 5.1 induction for closed sets | CC:328 closed_piece_induction uses Lindelöfness of the closed F, subcovers, upper bounds for finite parts of a chain, and zorn_subset. The enlargement of decreasing closed sets to open sets with empty intersection is SparseTwin044:141 exists_open_supersets_of_countablyMetacompactSpace. |
| Proposition 5.2 strategic assembly | ChoquetWinningStrategies:34–176 private Winnable, winnable_empty, winnable_union, winnable_step and good_sUnion, and public CoverGames.strategic_of_relative_selections. Its specialised induction is the proof of Lemma 5.1 with Q equal to winnability. CC:133 CScattered.strategicallyMenger and 261 CoverGames.strategicallyRothberger_of_scattered_quotient check the two kinds of pieces. |
| Corollary 5.3 | CC:274 choquet_rothberger_iff and 285 choquet_strategicallyRothberger_iff, assuming R₁ and countable metacompactness. CC:294 CoverGames.strategicallyRothberger_of_scattered and 299 CoverGames.strategicallyRothberger_of_choquet give the separate implications used for the theorem pages. |
| Example 5.4 | CC:484 CofiniteTopology.choquet_games, 503 CocountableTopology.choquet_games. For any uncountable underlying set. Compactness, T₁ and countable metacompactness of the cofinite space are explicit in the compiled conjunction. Co-countable complements are handled by PointGames:452–472 StronglyChoquetSpace.small_complements and cocountable. CoverGames:218,274,282 strategic_of_cocountable, cocountable, cofinite_space cover the residual points. The non-scattering argument uses Disconnectedness:85 and CC:202 for the T₀ reduction. SparseTwin046:155 CocountableTopology.anticompactSpace proves the countably infinite subset argument used to refute C-scattering. |
| Theorem 6.1 | CC:389 ScatteredBy.countable_cover, with no separation hypothesis. The proof takes the countable union of countable covers of the closed differences and adds K. |
| Corollary 6.2(a) | CC:421 Alster uses finite subcovers of compact sets. CC:427 CScattered.alster applies Theorem 6.1 to all finite unions, using IsGδ.sUnion, and expands them. CC:449 StronglyChoquetSpace.alster_of_menger includes the regular case. |
| Corollary 6.2(b),(c) | CC:456 CScattered.sigmaCompact uses the compact subsets as K. CC:467 ScatteredSpace.countable_of_gdelta_points uses all singletons. |
| Abstract, summary and website | Abstract and summary are Theorem 1.1, Corollary 5.3, Lemmas 4.1 and 5.1, Proposition 4.2 and Theorem 6.1. Article paragraphs 1–2 are the definitions and Theorem 1.1. Paragraphs 3–4 use Lemmas 2.1–2.2 and Proposition 3.3. Paragraph 5 uses Propositions 4.2 and 5.2 and Corollary 5.3. Paragraph 6 uses Theorem 6.1 and Corollary 6.2(c). The historical statements in the background and beginning of §6 are explicitly attributed and not relied on as proof steps. |

## Website pages

Each statement uses the named compiled theorem, with proof steps cross-referenced above. All paths are relative to content/theorems after promotion.

* c-scattered-lindelof-alster.md (general) → TopologyByExample.CScattered.alster.
* c-scattered-lindelof-gdelta-compact.md (general) → TopologyByExample.CScattered.sigmaCompact.
* choquet-menger-alster.md (general) → TopologyByExample.StronglyChoquetSpace.alster_of_menger.
* choquet-menger-c-scattered.md (general) → TopologyByExample.choquet_menger_iff.
* choquet-rothberger-quotient-criterion.md (general) → TopologyByExample.choquet_rothberger_iff.
* choquet-rothberger-scattered-quotient.md (general) → TopologyByExample.StronglyChoquetSpace.scattered_quotient_of_rothberger.
* countably-metacompact-lindelof-closed-induction.md (general) → TopologyByExample.closed_piece_induction.
* countably-metacompact-lindelof-gdelta-pieces.md (general) → TopologyByExample.ScatteredBy.countable_cover.
* countably-metacompact-lindelof-scattered-gdelta-points-implies-countable.md (implication) → TopologyByExample.ScatteredSpace.countable_of_gdelta_points.
* countably-metacompact-lindelof-scattered-implies-strategically-rothberger.md (implication) → TopologyByExample.CoverGames.strategicallyRothberger_of_scattered.
* hausdorff-choquet-rothberger-implies-scattered.md (implication) → TopologyByExample.StronglyChoquetSpace.scattered_of_rothberger.
* r1-countably-metacompact-choquet-rothberger-strategic.md (implication) → TopologyByExample.CoverGames.strategicallyRothberger_of_choquet.
* regular-countably-compact-pieces-strongly-choquet.md (general) → TopologyByExample.StronglyChoquetSpace.of_countablyCompact_pieces.
* relative-piece-rank.md (general) → TopologyByExample.scatteredBy_iff_rank.
* scattered-kolmogorov-quotient.md (general) → TopologyByExample.scatteredBy_inseparable_iff.
* scattered-quotient-implies-strategically-rothberger.md (general) → TopologyByExample.CoverGames.strategicallyRothberger_of_scattered_quotient.
* scattered-quotient-implies-strongly-choquet.md (general) → TopologyByExample.StronglyChoquetSpace.of_scattered_quotient.


## Independent review and revisions

The independent reader checked 46 exported types, the proof steps,
17 theorem pages and six typeset pages. The summary now states the
regular Hausdorff hypotheses. The induction uses ambient closed sets
throughout, including in the union of a chain and in the difference of
two closed sets. Its page and proof now say this explicitly. The
exposition uses the actual bounds of AdaptiveSelections and the
least-index choice in Paracompactness. We clarified neighbourhood
moves, non-strict inclusion, which closure is taken and the existence
of a member covering a whole part. Crossref subsequently confirmed
Yengulalp's bibliographic data under DOI 10.1016/j.topol.2016.02.003.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
