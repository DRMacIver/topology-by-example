/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinCharacters

/-!
# A character is determined by finitely many rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

variable {I J : Type}

theorem cancel_value (χ : Dual I J) {x y : Power I J} (h : χ (x * y) = 1) : χ x = χ y := by
  apply mul_right_cancel (b := χ y)
  rw [← map_mul, h, ← map_mul, power_square, map_one]

theorem finite_rows (χ : Dual I J) :
    ∃ R : Finset J, ∀ x y : Power I J, (∀ j ∈ R, x j = y j) → χ x = χ y := by
  have h : χ ⁻¹' ({-1} : Set Circle)ᶜ ∈ 𝓝 1 :=
    χ.continuous.continuousAt.preimage_mem_nhds
      (isClosed_singleton.isOpen_compl.mem_nhds (by
        change χ 1 ≠ -1
        rw [map_one]
        exact (Circle.neg_ne_self 1).symm))
  obtain ⟨R, _, _, hs⟩ := small h
  refine ⟨R, fun x y he ↦ cancel_value χ ((value χ _).resolve_right (hs ?_))⟩
  intro j hj
  have hm : (x * y) j = (1 : Power I J) j := by
    rw [Pi.mul_apply, he j hj, ← Pi.mul_apply, power_square]
  rw [hm]
  exact Agree.refl

/-- A row is active if some array supported on that row has nontrivial value. -/
def active (χ : Dual I J) : Set J :=
  {j | ∃ x, (∀ k, k ≠ j → x k = 1) ∧ χ x ≠ 1}

theorem active_finite (χ : Dual I J) : (active χ).Finite := by
  obtain ⟨R, hr⟩ := finite_rows χ
  refine R.finite_toSet.subset ?_
  rintro j ⟨x, hx, hn⟩
  by_contra hh
  exact hn ((hr x 1 (fun k hk ↦ hx k fun h ↦ hh (h ▸ hk))).trans (map_one χ))

/-- Inactive rows may all be discarded. -/
theorem active_agree (χ : Dual I J) (x y : Power I J) (he : ∀ j ∈ active χ, x j = y j) :
    χ x = χ y := by
  classical
  obtain ⟨R, hr⟩ := finite_rows χ
  suffices h : ∀ T : Finset J, ∀ y : Power I J, (∀ j ∈ active χ, x j = y j) →
      (∀ j ∈ R, j ∉ T → x j = y j) → χ x = χ y from h R y he (fun _ hj hn ↦ (hn hj).elim)
  intro T
  induction T using Finset.induction_on with
  | empty => exact fun y _ h ↦ hr x y fun j hj ↦ h j hj (Finset.notMem_empty j)
  | @insert j T _ ih =>
    intro z hz ha
    by_cases hj : j ∈ active χ
    · exact ih z hz fun k hk hn ↦ if h : k = j then h.symm ▸ hz j hj else
        ha k hk (by simp [hn, h])
    let w := Function.update z j (x j)
    have h₁ : χ x = χ w := by
      apply ih
      · exact fun k hk ↦ (hz k hk).trans
          (Function.update_of_ne (fun h : k = j ↦ hj (h ▸ hk)) _ _).symm
      intro k hk hn
      by_cases h : k = j
      · simp [w, h]
      simp [w, h, ha k hk (by simp [hn, h])]
    refine h₁.trans (cancel_value χ ?_)
    by_contra hn
    refine hj ⟨w * z, fun k hk ↦ ?_, hn⟩
    rw [Pi.mul_apply, show w k = z k from Function.update_of_ne hk _ _]
    exact congrFun (power_square z) k

end TopologyByExample.Leptin
