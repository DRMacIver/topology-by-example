/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParovicenkoConditions
public import Mathlib.Topology.Order.Basic

/-!
# Weight bounds from subbases and products

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Finite intersections of a subbasis preserve every infinite cardinal bound. -/
theorem WeightAtMost.of_subbasis {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    {S : Set (Set X)} (hS : ‹TopologicalSpace X› = generateFrom S) (hc : #S ≤ κ) :
    WeightAtMost X κ := by
  classical
  let B (F : Finset S) : Set X := ⋂ s ∈ F, (s : Set X)
  refine ⟨range B, ?_, ?_⟩
  · refine IsTopologicalBasis.of_isOpen_of_subset ?_ (isTopologicalBasis_of_subbasis hS) ?_
    · rintro _ ⟨F, rfl⟩
      apply isOpen_biInter_finset
      intro s _
      rw [hS]
      exact isOpen_generateFrom_of_mem s.property
    · rintro _ ⟨T, ⟨hTf, hTS⟩, rfl⟩
      let : Fintype T := hTf.fintype
      let f : T → S := fun t ↦ ⟨t.val, hTS t.property⟩
      refine ⟨Finset.univ.image f, ?_⟩
      ext x
      simp only [B, mem_iInter, Finset.mem_image, Finset.mem_univ, true_and,
        forall_exists_index, forall_apply_eq_imp_iff, mem_sInter]
      exact Subtype.forall
  · calc
      #(range B) ≤ #(Finset S) := mk_range_le
      _ ≤ #(List S) := mk_le_of_surjective List.toFinset_surjective
      _ ≤ max ℵ₀ #S := mk_list_le_max _
      _ ≤ κ := max_le hκ hc

/-- A linear order's order topology has weight bounded by its size and aleph zero. -/
theorem WeightAtMost.order [LinearOrder X] [OrderTopology X]
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hc : #X ≤ κ) : WeightAtMost X κ := by
  let S : Set (Set X) := {s | ∃ x, s = Ioi x ∨ s = Iio x}
  apply WeightAtMost.of_subbasis hκ (S := S) OrderTopology.topology_eq_generate_intervals
  have he : S = range (fun x ↦ Ioi x) ∪ range (fun x ↦ Iio x) := by
    ext s
    simp only [S, mem_ofPred_eq, mem_union, mem_range]
    constructor
    · rintro ⟨x, h | h⟩ <;> exact (by first | exact Or.inl ⟨x, h.symm⟩ | exact Or.inr ⟨x, h.symm⟩)
    · rintro (⟨x, rfl⟩ | ⟨x, rfl⟩) <;> exact ⟨x, by simp⟩
  rw [he]
  exact (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans hc) (mk_range_le.trans hc)).trans
    (add_eq_self hκ).le)

/-- A finite product preserves every infinite weight bound. -/
theorem WeightAtMost.prod {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (hX : WeightAtMost X κ) (hY : WeightAtMost Y κ) : WeightAtMost (X × Y) κ := by
  obtain ⟨A, hA, hcA⟩ := hX
  obtain ⟨B, hB, hcB⟩ := hY
  exact ⟨image2 (· ×ˢ ·) A B, hA.prod hB,
    mk_image2_le.trans ((mul_le_mul' hcA hcB).trans (mul_eq_self hκ).le)⟩

end TopologyByExample.ClopenPatterns
