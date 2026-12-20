# Verification map for TBE-J-00096

The manifest lists the supporting public declarations. Below, bare names refer to
TopologyByExample.MarkedCoarsening and names prefixed + refer to
TopologyByExample.

| Claim in main.tex | Supporting statements or proof steps |
| --- | --- |
| 1, opening table and example | See §7 below. For the explicit map use TwoCircles.swapSquare and TwoCircles.swapSquare_spec, with finite_power_fibre. A direct square map and identity on the two summands send all three marks to marks and have finite fibres, as in the proof of exists_moving_map. |
| 2, topology and elementary observations | MarkedCoarsening and its TopologicalSpace and T1Space instances, of, continuous_of, isClosed_val_preimage, nhds_eq, countable_compl. The definition gives the open criterion at each point of A. The reverse implication with closure A is by inclusion A ⊆ closure A. |
| Proposition 2.1 | countable_compl_of_isGδ, isGδ_singleton, not_isGδ_singleton, isGδ_singleton_iff, mapsTo_of_injective, continuous_of_injective, continuous_id_iff. No closedness assumption on A or D. |
| Proposition 2.2 | isConnected_of_mem, connected and locallyConnected. The large-open assumption is on X. |
| §3 convention | +CoveringDimLe is the indexed finite shrinking formulation throughout. Taking unions by assigned index is precisely the standard grouping of a refining cover, so multiplicity cannot increase. |
| Lemma 3.1 | +CoveringDimLe.obstruction and +CoveringDimLe.encard_le_of_cocountable, on an arbitrary T₁ space. The former only requires the extra point to have uncountable neighbourhoods. |
| Lemma 3.2 | +disjoint_open_refinement_of_countable in CoarseningDimension, with the private extension lemma maintaining disjoint closures, on any regular space. |
| Theorem 3.3 | coveringDimLe, encard_le, coveringDimLe_iff. The old marks form a finite closed set in the upper direction. The lower bound does not require regularity. Extended cardinal inequality includes infinite markings. |
| Lemma 4.1, sequence arguments | +seqCompactSpace_of_compactSpace_of_countable, +isSeqCompact_of_isCompact_countable, +isClosed_of_isSeqCompact_unique, +isClosed_of_isCompact_countable_unique, +t1Space_of_uniqueSequentialLimitsSpace, +seqContinuous_of_countable_closed_preimages, +continuous_iff_countable_closed_preimages. In CoarseningSequences the proof excludes the proposed limit from the countable closed hull and bounds the range by a finite initial segment of the original sequence. |
| Lemma 4.1, compact arguments | +continuousOn_preimage_of_countable_closed_preimages, +isClosed_image_of_countable_closed_preimages, +isCountablyCompact_image_of_countable_closed_preimages, +continuous_of_compact_of_countable_closed_preimages, +continuous_of_compactlyGenerated_of_countable_closed_preimages. |
| Theorem 4.2 | isClosed_image, seqContinuous_val, tendsto_iff, continuous_val_comp, uniqueSequentialLimits, isCompact_image_iff and continuous_comp_iff. For metric spaces use +isCompact_of_countablyCompact_metrizable, isCompact_iff and continuous_iff. |
| Singular data after 4.2 | seqEquiv specialises +SeqEquiv.mapEquiv, +SeqEquiv.singularIso, +SeqEquiv.homEquiv, +SeqEquiv.homotopyMulEquiv and +SeqEquiv.fundamentalEquiv. Each equivalence uses precisely the identity on points. In the group statement the Lean index n runs over π_(n+1), covering all positive degrees. |
| Theorem 4.3 | kTwoHausdorff, compact_inter, countable_compact_of_weak, kOneHausdorff_of_countable_compact, compact_separation_iff, compactlyGenerated_iff. For the exterior-point argument see +CompactTests.k1h_kc and for KC implying weak Hausdorff see +weakHausdorff_of_kc, applied in compact_separation_iff. Only the three equivalences with countability require A nonempty. |
| Theorem 5.1 and consequences | continuous_between_iff, continuous_of_fibres, continuous_of_mapsTo, countable_fibres, constant_of_unmarked, fixed_singleton. Unique sequential limits and old Gδ points are only required in the target in 5.1. Closedness of A or B is unnecessary. |
| Corollary 5.2 | coarsen, restore, restore_closure, homeomorphic_iff, stabiliser, stabiliserEquiv and stabiliserEquiv_apply. Group isomorphism preserves the underlying action. No claim about a topology on the group. |
| Lemma 6.1 | +Circle.nonempty_onePoint_real_homeomorph, orderIso_finite using private stretch and insert_max, match_point using private away and match_away. Both marked and unmarked cases send the prescribed point to infinity in each chart. |
| Theorem 6.2 | marks, finite_marks_of_finite, component, circles_homeomorphic_iff (private matching_counts, of_matching and of_matching_counts), orbit_iff, finitelyManyOrbits, not_openOrbits and large_circles. These use a fixed finite nonempty discrete index type in both families. |
| Theorem 6.3 | polygon_of_card, normalise, IsPolygon, IsPolygon.rotation, IsPolygon.power, exists_derangement using private permute_single, exists_moving_map using finite_power_fibre, fixed_by_homeomorph and the two polygon criteria. circles_fixed_iff transports the results to arbitrary markings on finitely many circles. A common fixed point also follows immediately from orbit_iff. The single-mark condition is expressed as a singleton on one summand and emptiness on the others. |
| §7 and opening table | In the TwoCircles namespace use compact, probes, kTwoHausdorff, connected, locallyConnected, joined_iff, not_pathConnected, not_weakHausdorff, encard, dimension, pair_ncard and the six explicit fixed-point declarations fixed_one, homeomorphismFixed_one, not_fixed_two, not_homeomorphismFixed_two, not_fixed_three, homeomorphismFixed_three. Substituting the empty set, singleton or pair into dimension gives the exact displayed dimensions. |
| Abstract, summary and web article | Theorem 3.3 and both directions of its proof supply the dimension paragraph. Theorems 4.2 and 5.1, Corollary 5.2 and Theorems 6.2–6.3 supply the preservation, recognition and self-map claims. For the non-Gδ characterization use Proposition 2.1. The path assertion is TwoCircles.joined_iff. |

## Literature and credit

Before drafting, read TBE-J-00077, its mathematical proofs and the
accompanying research note. The module Operators.CocountableCoarsening
credits Deklan Webster for the noncompact extension. Searched zbMATH Open with cocountable,
co-countable, covering dimension with non-Hausdorff, sequential
coreflection and non-Hausdorff with fixed point property. The indexed
review of Zbl 1577.54026 concerns extensions by zero-dimensional
topologies and the indexed summary of Zbl 0985.54035 concerns common
points of limiting maps. Further indexed accounts inspected included
Zbl 0549.54021 on stratifiable spaces and 0676.54028 on condensations.
Some narrower joint queries returned HTTP 404 and were inconclusive.
OpenAlex queries for cocountable topologies, coarser topologies and
covering dimension, weak Hausdorffness, fixed points, homeomorphism
groups and compact generation gave the records in the worker notebook.
Checked the OpenAlex and Crossref abstract of Clontz and Crossref
bibliographic records for Franklin, Hong, Clontz and Williams. These
external papers give context. No proof depends on an unchecked
statement from their abstracts.

## Validation

The targeted warning-as-error builds passed.
The catalogue checker against the compiled
TopologyByExample.Spaces.MarkedCoarseningExamples accepted all 127
article declarations. A separate 58 checks for the spaces and
general theorem records passed in the same way. The three targeted
staging.check calls using the isolated parcel reported no blockers,
placeholders or pins. Three local pdflatex runs gave seven pages,
no warnings and no overfull or underfull boxes.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
