/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DominatingScale

/-!
# Operations on concentrated Cantor subspaces

Continuous images preserve concentration on the image of the core. Adjoining
a set smaller than the concentration cardinal preserves concentration as
well. The exact cardinality calculation for a coded dominating scale is
included for the strict-inequality branch of the size-d example.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Continuous images preserve concentration on the image of the same core. -/
theorem ConcentratedOn.image {A Q : Set (ℕ → Bool)} {κ : Cardinal}
    (hA : ConcentratedOn A Q κ) (f : (ℕ → Bool) → ℕ → Bool) (hf : Continuous f) :
    ConcentratedOn (f '' A) (f '' Q) κ := by
  intro U hU hQU
  have hQpre : Q ⊆ f ⁻¹' U := fun _ hq ↦ hQU (mem_image_of_mem f hq)
  have hs : f '' A \ U ⊆ f '' (A \ f ⁻¹' U) := by
    rintro y ⟨⟨x, hx, rfl⟩, hy⟩
    exact ⟨x, ⟨hx, hy⟩, rfl⟩
  exact ((mk_le_mk_of_subset hs).trans mk_image_le).trans_lt
    (hA _ (hU.preimage hf) hQpre)

/-- Adjoining a smaller set preserves concentration on the original core. -/
theorem ConcentratedOn.union_small {A B Q : Set (ℕ → Bool)} {κ : Cardinal}
    (hA : ConcentratedOn A Q κ) (hB : #B < κ) (hκ : ℵ₀ ≤ κ) :
    ConcentratedOn (B ∪ A) Q κ := by
  intro U hU hQU
  have hs : (B ∪ A) \ U ⊆ B ∪ (A \ U) := by
    rintro x ⟨hx, hxU⟩
    exact hx.elim Or.inl (fun ha ↦ Or.inr ⟨ha, hxU⟩)
  exact ((mk_le_mk_of_subset hs).trans (mk_union_le _ _)).trans_lt
    (Cardinal.add_lt_of_lt hκ hB (hA U hU hQU))

/-- A family in which no later member lies eventually below an earlier one is injective. -/
theorem injective_of_no_later_eventually_le {J : Type*} [LinearOrder J]
    (f : J → ℕ → ℕ) (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a) :
    Function.Injective f := by
  intro a b he
  rcases lt_trichotomy a b with hab | hab | hba
  · exact False.elim (hi a b hab (Eventually.of_forall fun n ↦ (congrFun he n).symm.le))
  · exact hab
  · exact False.elim (hi b a hba (Eventually.of_forall fun n ↦ (congrFun he n).le))

/-- A coded d-scale with finite supports has exactly d points. -/
theorem cardinal_withFiniteSupport_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a) :
    #(withFiniteSupport f) = dominatingNumber := by
  have hc : #(range (fun a ↦ rangeCode (f a))) = dominatingNumber :=
    (mk_range_eq _ (injective_scale_codes f hf
      (injective_of_no_later_eventually_le f hi))).trans cardinal_dominatingIndex
  apply le_antisymm
  · calc
      #(withFiniteSupport f) ≤ #finiteSupport + #(range (fun a ↦ rangeCode (f a))) :=
        mk_union_le _ _
      _ ≤ ℵ₀ + dominatingNumber := add_le_add
        (le_aleph0_iff_set_countable.mpr countable_finiteSupport) hc.le
      _ = dominatingNumber := Cardinal.add_eq_right aleph0_lt_dominatingNumber.le
        aleph0_lt_dominatingNumber.le
  · rw [← hc]
    exact mk_le_mk_of_subset subset_union_right

end TopologyByExample.ScaleSets
