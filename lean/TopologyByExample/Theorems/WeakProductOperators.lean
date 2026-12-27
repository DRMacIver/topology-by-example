/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductSelectors
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Recovering finite witnesses from increasing unions

An operator commuting with increasing unions of length at most κ
is already determined on sets of size at most κ by its restrictions
to finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

open Cardinal

variable {Y : Type} {κ : Cardinal.{0}}

/-- Commutation with increasing unions indexed by cardinals up to κ. -/
def PreservesChains (κ : Cardinal.{0}) (O : Set Y → Set (Set Y)) : Prop :=
  ∀ μ : Cardinal.{0}, μ ≤ κ → ∀ B : μ.ord.ToType → Set Y, Monotone B →
    #(⋃ i, B i) ≤ κ → O (⋃ i, B i) = ⋃ i, O (B i)

theorem finite_witness {O : Set Y → Set (Set Y)} (h : PreservesChains κ O)
    {A : Set Y} (ha : #A ≤ κ) {P : Set Y} (hp : P ∈ O A) :
    ∃ F ⊆ A, F.Finite ∧ P ∈ O F := by
  suffices ∀ μ : Cardinal.{0}, ∀ D : Set Y, #D = μ → #D ≤ κ → P ∈ O D →
      ∃ F ⊆ D, F.Finite ∧ P ∈ O F from this #A A rfl ha hp
  intro μ
  induction μ using WellFoundedLT.induction with
  | ind μ ih =>
    intro D hd hle hm
    rcases D.finite_or_infinite with hf | hi
    · exact ⟨D, Subset.rfl, hf, hm⟩
    have hu : ℵ₀ ≤ μ := (aleph0_le_mk_set.mpr hi).trans_eq hd
    obtain ⟨e⟩ := Cardinal.eq.mp ((mk_ord_toType μ).trans hd.symm)
    let B (i : μ.ord.ToType) := (Subtype.val ∘ e) '' Iic i
    have hb : Monotone B := fun _ _ h ↦ image_mono (Iic_subset_Iic.mpr h)
    have hs (i) : B i ⊆ D := image_subset_iff.mpr fun j _ ↦ (e j).property
    have he : ⋃ i, B i = D := by
      refine (iUnion_subset hs).antisymm fun y hy ↦ ?_
      let i := e.symm ⟨y, hy⟩
      exact mem_iUnion.mpr ⟨i, i, mem_Iic.mpr le_rfl, by simp [i]⟩
    have hc := h μ (hd.symm.le.trans hle) B hb (by rwa [he])
    rw [he] at hc
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ▸ hm)
    have hj : #(B i) < μ :=
      mk_image_le.trans_lt ((mk_Iic_lt i (by simp) (by simpa using hu)).trans_eq
        (mk_ord_toType _))
    obtain ⟨F, hf, hff, hp'⟩ := ih _ hj _ rfl ((mk_le_mk_of_subset (hs i)).trans hle) hi
    exact ⟨F, hf.trans (hs i), hff, hp'⟩

end TopologyByExample.WeakProduct
