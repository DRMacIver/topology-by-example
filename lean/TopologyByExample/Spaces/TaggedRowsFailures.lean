/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsLocal
public import TopologyByExample.Theorems.SigmaStabilitySlices

/-!
# Bounding the first failed test

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Factor

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PSpace G]

variable {F : OmegaOne → G → Set G}

/-- Agreement on an initial segment of tests. -/
def cell (F : OmegaOne → G → Set G) (i : OmegaOne) (x : G) : Set G :=
  {y | ∀ j ≤ i, F j y = F j x}

omit [Group G] [IsTopologicalGroup G] in
theorem cell_nhds (hf : ∀ i, Local (F i)) (i : OmegaOne) (x : G) :
    cell F i x ∈ 𝓝 x := by
  have := (OmegaOne.countable_Iic i).to_subtype
  have hs (j : Iic i) : {y | F j.val y = F j.val x} ∈ 𝓝 x := hf _ x
  exact mem_of_superset (SigmaStability.inter_nhds _ hs) fun _ h j hj ↦
    mem_iInter.mp h ⟨j, hj⟩

omit [Group G] [IsTopologicalGroup G] in
theorem local_cell (hf : ∀ i, Local (F i)) (i : OmegaOne) : Local (cell F i) := by
  intro x
  refine mem_of_superset (cell_nhds hf i x) fun y h ↦ Set.ext fun z ↦ ?_
  exact ⟨fun hy j hj ↦ (hy j hj).trans (h j hj),
    fun hx j hj ↦ (hx j hj).trans (h j hj).symm⟩

theorem bound (h : RFactorizableGroup G) (hf : ∀ i, Local (F i)) (x : G)
    {C : Set G} (hc : IsClopen C)
    (hs : ∀ y, (∀ i, F i y = F i x) → y ∈ C) : ∃ i, cell F i x ⊆ C := by
  classical
  let o : OmegaOne := Classical.arbitrary _
  have fail (y : G) : ∃ i : OmegaOne, (y ∈ C → i = o) ∧ (y ∉ C →
      F i y ≠ F i x ∧ ∀ j < i, F j y = F j x) := by
    by_cases hy : y ∈ C
    · exact ⟨o, fun _ ↦ rfl, fun hn ↦ (hn hy).elim⟩
    obtain ⟨i, hi, hm⟩ := wellFounded_lt.has_min {j | F j y ≠ F j x}
      (not_forall.mp (mt (hs y) hy))
    exact ⟨i, fun h' ↦ (hy h').elim, fun _ ↦ ⟨hi, fun j hj ↦
      by_contra fun hn ↦ hm j hn hj⟩⟩
  choose u hu ht using fail
  have loc : Local u := by
    intro y
    by_cases hy : y ∈ C
    · exact mem_of_superset (hc.isOpen.mem_nhds hy) fun z hz ↦ (hu z hz).trans (hu y hy).symm
    refine mem_of_superset (inter_mem (hc.isClosed.isOpen_compl.mem_nhds hy)
      (cell_nhds hf (u y) y)) fun z hz ↦ ?_
    obtain ⟨h₁, h₂⟩ := ht y hy
    obtain ⟨h₃, h₄⟩ := ht z hz.1
    exact le_antisymm (le_of_not_gt fun h' ↦
      h₁ ((hz.2 _ le_rfl).symm.trans (h₄ _ h'))) (le_of_not_gt fun h' ↦
      h₃ ((hz.2 _ h'.le).trans (h₂ _ h')))
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable h loc)
  exact ⟨b, fun y hy ↦ by_contra fun hn ↦
    (ht y hn).1 (hy _ (hb (mem_range_self y)))⟩

end Factor

end TopologyByExample.TaggedRows
