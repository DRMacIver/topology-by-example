/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductMarkers
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# How many labels do markers need?

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

open Cardinal

/-- A neighbourhood base indexed by I. -/
def Based {Y : Type} [TopologicalSpace Y] (p : Y) (I : Type) : Prop :=
  ∃ B : I → Set Y, (∀ i, B i ∈ 𝓝 p) ∧ ∀ U ∈ 𝓝 p, ∃ i, B i ⊆ U

namespace Markers

variable {Y I L : Type} [TopologicalSpace Y] {p : Y} [Infinite I]

theorem based (M : Markers p I) : Based p I := by
  obtain ⟨e⟩ := Cardinal.eq.mp (mk_finset_of_infinite I)
  refine ⟨fun i ↦ ⋂ l ∈ e.symm i, (M.patch l)ᶜ,
    fun i ↦ (biInter_finset_mem _).mpr fun l _ ↦ M.away l, fun U hu ↦ ?_⟩
  obtain ⟨F, hf⟩ := M.detects U hu
  refine ⟨e F, ?_⟩
  simp only [e.symm_apply_apply]
  exact fun y hy ↦ hf y fun l hl ↦ mem_iInter₂.mp hy l hl

theorem shrink (M : Markers p L) (h : Based p I) : Nonempty (Markers p I) := by
  classical
  obtain ⟨B, hb, hh⟩ := h
  choose F hf using fun i ↦ M.detects _ (hb i)
  let S := ⋃ i, (F i : Set L)
  have hs : #S ≤ #I := by
    have hk := aleph0_le_mk I
    exact (mk_iUnion_le _).trans
      (mul_le_of_le hk le_rfl (ciSup_le' fun i ↦ (F i).countable_toSet.le_aleph0.trans hk))
  obtain ⟨e⟩ := hs
  let P (i : I) := ⋃ j : S, ⋃ _ : e j = i, M.patch j
  have he (j : S) : P (e j) = M.patch j := by
    ext y
    refine ⟨fun hy ↦ ?_, fun hy ↦ mem_iUnion₂.mpr ⟨j, rfl, hy⟩⟩
    obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp hy
    exact e.injective hk ▸ hm
  have hn (i) (hi : i ∉ range e) : P i = ∅ :=
    eq_empty_iff_forall_notMem.mpr fun _ h ↦ by
      obtain ⟨j, hj, -⟩ := mem_iUnion₂.mp h
      exact hi ⟨j, hj⟩
  refine ⟨⟨P, fun i ↦ isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ M.isOpen _,
    fun i ↦ ?_, fun y ↦ ?_, fun U hu ↦ ?_⟩⟩
  · by_cases hi : i ∈ range e
    · obtain ⟨j, rfl⟩ := hi
      rw [he]
      exact M.away _
    rw [hn i hi, compl_empty]
    exact univ_mem
  · refine (((M.finite y).preimage
      (show Function.Injective (Subtype.val : S → L) from Subtype.val_injective).injOn).image
      e).subset ?_
    intro i hi
    obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp hi
    exact ⟨j, hm, hj⟩
  obtain ⟨i, hi⟩ := hh U hu
  let f : ↥(F i) → I := fun j ↦ e ⟨j, mem_iUnion.mpr ⟨i, j.property⟩⟩
  refine ⟨Finset.univ.image f, fun y hy ↦ hi (hf i y ?_)⟩
  intro l hl
  let j : ↥(F i) := ⟨l, hl⟩
  have hz := hy _ (Finset.mem_image_of_mem f (Finset.mem_univ j))
  exact fun hyl ↦ hz (mem_iUnion₂.mpr ⟨⟨l, mem_iUnion.mpr ⟨i, hl⟩⟩, rfl, hyl⟩)

end Markers

end TopologyByExample.WeakProduct
