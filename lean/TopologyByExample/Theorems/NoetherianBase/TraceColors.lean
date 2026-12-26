/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Coloring
public import Mathlib.SetTheory.Cardinal.NatCard

/-!
# Colouring traces and their fibers

Trace comparisons within each finite level need no colours. A countable
lower bound on the number of colours allows one compression argument for both
finite and infinite levels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase


/-- A uniform upper bound on the number of trace colours at each level. -/
def colorSize (κ : Cardinal.{0}) := max ℵ₀ (2 ^ κ)

theorem colorSize_infinite (κ : Cardinal.{0}) : ℵ₀ ≤ colorSize κ := le_max_left _ _

theorem colorSize_mono {κ μ : Cardinal.{0}} (h : κ ≤ μ) : colorSize κ ≤ colorSize μ :=
  max_le_max le_rfl (power_le_power_left two_ne_zero h)

theorem color_exact (X I : Type) {κ : Cardinal.{0}} (h : colorSize κ ≤ #I) :
    ∃ f : Set X → I, ∀ s t : Set X, #s = κ → #t = κ → s ⊆ t → f s = f t → s = t := by
  rcases le_or_gt ℵ₀ κ with hk | hk
  · let K := ((2 : Cardinal.{0}) ^ κ).ord.ToType
    have hK : #K = 2 ^ κ := mk_ord_toType _
    obtain ⟨e⟩ := (Cardinal.le_def K I).mp (hK.trans_le ((le_max_right _ _).trans h))
    obtain ⟨f, hf⟩ := color_small_sets X K hk hK
    exact ⟨e ∘ f, fun s t hs ht hst he ↦ hf s t hs.le ht.le hst (e.injective he)⟩
  · obtain ⟨i⟩ := mk_ne_zero_iff.mp
      (aleph0_pos.trans_le ((colorSize_infinite κ).trans h)).ne'
    refine ⟨fun _ ↦ i, fun s t hs ht hst _ ↦ ?_⟩
    have hfin : t.Finite := lt_aleph0_iff_set_finite.mp (ht.trans_lt hk)
    apply hfin.eq_of_subset_of_card_le hst
    rw [← toNat_mk, ← toNat_mk, hs, ht]

/-- Label elements of a family injectively within each fiber. -/
theorem label_fibers {A B I : Type} [Nonempty I] (F : Set A) (T : A → B)
    (h : ∀ a ∈ F, #{b ∈ F | T b = T a} ≤ #I) :
    ∃ c : A → I, ∀ a ∈ F, ∀ b ∈ F, T a = T b → c a = c b → a = b := by
  classical
  let P (t : B) := {a ∈ F | T a = t}
  have hf (t : B) : ∃ f : A → I, InjOn f (P t) := by
    by_cases ht : (P t).Nonempty
    · obtain ⟨a, ha, rfl⟩ := ht
      obtain ⟨e⟩ := (Cardinal.le_def (P (T a)) I).mp (h a ha)
      let f (x : A) := if hx : x ∈ P (T a) then e ⟨x, hx⟩ else Classical.ofNonempty
      refine ⟨f, ?_⟩
      intro x hx y hy he
      simp only [f, dite_eq_left hx, dite_eq_left hy] at he
      exact congrArg Subtype.val (e.injective he)
    · exact ⟨fun _ ↦ Classical.ofNonempty, fun x hx ↦ (ht ⟨x, hx⟩).elim⟩
  choose f hf using hf
  refine ⟨fun a ↦ f (T a) a, fun a ha b hb ht he ↦ ?_⟩
  change f (T a) a = f (T b) b at he
  rw [ht] at he
  exact hf (T b) ⟨ha, ht⟩ ⟨hb, rfl⟩ he


end TopologyByExample.NoetherianBase
