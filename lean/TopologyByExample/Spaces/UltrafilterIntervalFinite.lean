/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterIntervalRegions

/-!
# Compactness of regions with ultrafilter endpoints

A finite union of bounded intervals gives a finite union of compact
segments. Conversely, a finite subcover by segments records a finite
decomposition of the ordinary trace into bounded intervals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.UltrafilterIntervals

open Space

variable {U : Set ℝ} {a b : ℝ}

/-- Adding an open interval adds precisely its compact segment. -/
theorem fill_union_Ioo (hab : a < b) :
    fill (Ioo a b ∪ U) = segment a b ∪ fill U := by
  rw [← fill_Ioo hab]
  refine le_antisymm ?_ (union_subset (fill_mono subset_union_left)
    (fill_mono subset_union_right))
  rintro (x | ⟨x, _ | _, p⟩) h
  · exact h
  · obtain ⟨c, hc, hs⟩ := h
    rcases le_or_gt x a with ha | ha
    · exact Or.inr ⟨c, hc, fun t ht ↦
        (hs ht).resolve_left fun h ↦ (ht.2.trans_le ha).not_ge h.1.le⟩
    rcases le_or_gt x b with hb | hb
    · exact Or.inl ⟨a, ha, Ioo_subset_Ioo_right hb⟩
    refine Or.inr ⟨max b c, max_lt hb hc, fun t ht ↦ ?_⟩
    obtain ⟨htb, htc⟩ := max_lt_iff.mp ht.1
    exact (hs ⟨htc, ht.2⟩).resolve_left fun h ↦ htb.not_ge h.2.le
  obtain ⟨c, hc, hs⟩ := h
  rcases le_or_gt b x with hb | hb
  · exact Or.inr ⟨c, hc, fun t ht ↦
      (hs ht).resolve_left fun h ↦ (hb.trans_lt ht.1).not_ge h.2.le⟩
  rcases le_or_gt a x with ha | ha
  · exact Or.inl ⟨b, hb, Ioo_subset_Ioo_left ha⟩
  refine Or.inr ⟨min a c, lt_min ha hc, fun t ht ↦ ?_⟩
  obtain ⟨hta, htc⟩ := lt_min_iff.mp ht.2
  exact (hs ⟨ht.1, htc⟩).resolve_left fun h ↦ hta.not_ge h.1.le

/-- A finite union of nonempty bounded open intervals. -/
def FiniteIntervals (U : Set ℝ) : Prop :=
  ∃ I : Set (ℝ × ℝ), I.Finite ∧ (∀ i ∈ I, i.1 < i.2) ∧ U = ⋃ i ∈ I, Ioo i.1 i.2

/-- A finite interval decomposition gives a compact region. -/
theorem FiniteIntervals.isCompact (h : FiniteIntervals U) : IsCompact (fill U) := by
  obtain ⟨I, hf, hI, rfl⟩ := h
  induction I, hf using Set.Finite.induction_on with
  | empty =>
    suffices fill ∅ = ∅ by simp [this]
    apply eq_empty_iff_forall_notMem.mpr
    intro y hy
    obtain ⟨a, b, hab, hs, _⟩ := exists_segment isOpen_empty hy
    exact (nonempty_Ioo.mpr hab).not_subset_empty hs
  | @insert i I _ _ ih =>
    have hi := hI i (mem_insert _ _)
    rw [biUnion_insert, fill_union_Ioo hi]
    exact (compact_segment hi).union (ih fun j hj ↦ hI j (mem_insert_of_mem i hj))

/-- A region is compact exactly when its trace is a finite union of bounded intervals. -/
theorem Domain.compactSpace_iff (D : Domain) :
    CompactSpace D.Region ↔ FiniteIntervals D.carrier := by
  rw [← isCompact_iff_compactSpace]
  refine ⟨fun h ↦ ?_, FiniteIntervals.isCompact⟩
  let I := {i : ℝ × ℝ | i.1 < i.2 ∧ Ioo i.1 i.2 ⊆ D.carrier}
  have hc : fill D.carrier ⊆ ⋃ i ∈ I, segment i.1 i.2 := by
    intro y hy
    obtain ⟨a, b, hab, hs, hm⟩ := exists_segment D.isOpen hy
    exact mem_iUnion₂.mpr ⟨(a, b), ⟨hab, hs⟩, hm⟩
  obtain ⟨J, hj, hf, hs⟩ := h.elim_finite_subcover_image (b := I)
    (c := fun i : ℝ × ℝ ↦ segment i.1 i.2) (fun _ hi ↦ isOpen_segment hi.1) hc
  refine ⟨J, hf, fun i hi ↦ (hj hi).1, le_antisymm ?_ ?_⟩
  · intro x hx
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hs (line_mem_fill.mpr hx))
    exact mem_iUnion₂.mpr ⟨i, hi, line_mem_segment.mp hm⟩
  exact iUnion₂_subset fun i hi ↦ (hj hi).2

end TopologyByExample.UltrafilterIntervals
