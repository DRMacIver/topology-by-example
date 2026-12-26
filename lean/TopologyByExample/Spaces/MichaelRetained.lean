/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelCovers
public import TopologyByExample.Spaces.MichaelBases
public import TopologyByExample.Theorems.GridProperties

/-!
# The retained subspace of a Michael modification

The retained points form a closed copy of the old subspace. The
modification is Lindelöf exactly when this copy is Lindelöf and every
open neighbourhood of it has countable complement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

variable {X : Type} [TopologicalSpace X] {D L : Set X}

/-- The retained subspace is a closed copy of the original subspace. -/
theorem closedEmbedding_keep : IsClosedEmbedding (keep L : D → _) := by
  refine ⟨⟨isInducing_iff_nhds.mpr fun d ↦ ?_, fun _ _ h ↦
    Subtype.ext (congrArg out h)⟩, closed_keep⟩
  rw [nhds_keep (show out (keep L d) ∈ D from d.property), comap_comap]
  exact nhds_subtype_eq_comap

/-- In a concentrated modification it suffices to cover the retained points. -/
theorem lindelof [LindelofSpace D] (h : Concentrated D L) :
    LindelofSpace (Space D L) := by
  have hd : IsLindelof (range (keep L : D → _)) := by
    rw [← image_univ]
    exact isLindelof_univ.image closedEmbedding_keep.continuous
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hu he ↦ ?_⟩
  obtain ⟨I, hi, hs⟩ := hd.elim_countable_subcover U hu ((subset_univ _).trans he)
  have ho := isOpen_biUnion (s := I) fun i _ ↦ hu i
  have hc := concentrated_iff.mp h _ ho hs
  obtain ⟨J, hj, ht⟩ := hc.isLindelof.elim_countable_subcover U hu ((subset_univ _).trans he)
  refine ⟨I ∪ J, hi.union hj, fun p _ ↦ ?_⟩
  by_cases hp : p ∈ ⋃ i ∈ I, U i
  · obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp hp
    exact mem_iUnion₂.mpr ⟨i, .inl hi, hpi⟩
  obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp (ht hp)
  exact mem_iUnion₂.mpr ⟨i, .inr hi, hpi⟩

/-- Lindelöfness splits into an intrinsic test and an ambient concentration test. -/
theorem lindelof_criterion :
    LindelofSpace (Space D L) ↔ LindelofSpace D ∧ Concentrated D L := by
  constructor
  · intro _
    refine ⟨⟨?_⟩, concentrated_of_lindelof⟩
    rw [(closedEmbedding_keep (L := L)).isInducing.isLindelof_iff, image_univ]
    exact closed_keep.isLindelof
  rintro ⟨_, hc⟩
  exact lindelof hc

/-- Dense retained points in a nonempty perfect T₁ space obstruct scatteredness. -/
theorem not_scattered [Nonempty X] [T1Space X] [PerfectSpace X] (hd : Dense D) :
    ¬ScatteredSpace (Space D L) := by
  have hD : Preperfect D := preperfect_iff_perfect_closure.mpr
    (hd.closure_eq.symm ▸ PerfectSpace.univ_perfect X)
  have hp : Preperfect (range (keep L : D → _)) := by
    apply preperfect_iff_nhds.mpr
    rintro _ ⟨d, rfl⟩ V hv
    rw [nhds_keep (show out (keep L d) ∈ D from d.property)] at hv
    obtain ⟨U, hu, hs⟩ := mem_comap.mp hv
    obtain ⟨y, ⟨hy, hyD⟩, hn⟩ := preperfect_iff_nhds.mp hD d.val d.property U hu
    exact ⟨keep L ⟨y, hyD⟩, ⟨hs hy, mem_range_self _⟩, fun he ↦ hn (congrArg out he)⟩
  intro _
  obtain ⟨x, hx⟩ := hd.nonempty
  exact (show (range (keep L : D → _)).Nonempty from ⟨_, mem_range_self ⟨x, hx⟩⟩).ne_empty
    (ScatteredSpace.eq_empty_of_preperfect _ hp)

end TopologyByExample.MichaelModification
