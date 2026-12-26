/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Word

/-!
# Scheduling pairs on an infinite initial ordinal

At every stage process one pair of indices at most the current stage. A spare coordinate
in a bijection with the cube ensures every pair occurs after both its indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

/-- The initial ordinal of a cardinal, as a well-ordered type. -/
abbrev Stage (κ : Cardinal.{u}) := κ.ord.ToType

variable {κ : Cardinal.{u}}

theorem stage_size (κ : Cardinal.{u}) : #(Stage κ) = κ := mk_ord_toType _

theorem stage_small (i : Stage κ) : #(Iio i) < κ :=
  (mk_Iio_lt i (by rw [stage_size, Ordinal.type_toType])).trans_eq (stage_size _)

theorem stage_closed_small (hκ : ℵ₀ ≤ κ) (i : Stage κ) : #(Iic i) < κ :=
  (mk_Iic_lt i (by rw [stage_size, Ordinal.type_toType])
    (by rw [stage_size]; exact hκ)).trans_eq (stage_size _)

theorem stage_nonempty (hκ : ℵ₀ ≤ κ) : Nonempty (Stage κ) := by
  have : Infinite (Stage κ) := aleph0_le_mk_iff.1 (by rwa [stage_size])
  infer_instance

theorem schedule (hκ : ℵ₀ ≤ κ) :
    ∃ f : Stage κ → Stage κ × Stage κ, Function.Surjective f ∧
      ∀ i, (f i).1 ≤ i ∧ (f i).2 ≤ i := by
  have he : #(Stage κ) = #(Stage κ × Stage κ × Stage κ) := by
    simp only [mk_prod, lift_id, stage_size, mul_eq_self hκ]
  obtain ⟨e⟩ := Cardinal.eq.1 he
  refine ⟨fun i ↦ (min i (e i).1, min i (e i).2.1), ?_,
    fun i ↦ ⟨min_le_left _ _, min_le_left _ _⟩⟩
  rintro ⟨a, b⟩
  have hex : ∃ c, max a b ≤ e.symm (a, b, c) := by
    by_contra! h
    let g : Stage κ → Iio (max a b) := fun c ↦ ⟨_, h c⟩
    have hg : Function.Injective g := by
      intro c d hcd
      exact congrArg (fun v : Stage κ × Stage κ × Stage κ ↦ v.2.2)
        (e.symm.injective (congrArg Subtype.val hcd))
    exact (stage_small (max a b)).not_ge ((stage_size _).symm.trans_le (mk_le_of_injective hg))
  obtain ⟨c, hc⟩ := hex
  refine ⟨e.symm (a, b, c), ?_⟩
  simp only [e.apply_symm_apply]
  exact Prod.ext (min_eq_right (max_le_iff.mp hc).1) (min_eq_right (max_le_iff.mp hc).2)

end TopologyByExample.CofinalitySpectrum
