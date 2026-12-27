/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Separated
public import TopologyByExample.Theorems.Banach.Sequence.Density

/-!
# A lower bound for the density of bounded families

Every word in a bounded separated alphabet gives a point of ℓ∞,
and the words are separated in its norm. Two symbols suffice for
the lower bound with a separable coefficient space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinal Cardinals
open scoped ENNReal ZeroAtInfty lp

universe u v w z

variable (I : Type u) {E : Type v} [NormedAddCommGroup E]

/-- Exponentiate a bounded separated family using the sup norm. -/
theorem power_le_density_lInfty {A : Type v} (x : A → E) (hx : ∀ a, ‖x a‖ ≤ 1)
    {r : ℝ} (hr : 0 < r) (hs : ∀ a b, a ≠ b → r ≤ dist (x a) (x b)) :
    lift.{u} #A ^ lift.{v} #I ≤ density ℓ^∞(I, E) := by
  let g (f : I → A) : ℓ^∞(I, E) :=
    ⟨fun i ↦ x (f i), memℓp_infty ⟨1, by rintro _ ⟨i, rfl⟩; exact hx _⟩⟩
  rw [← mk_arrow, ← cellularity_eq_density]
  refine mk_le_cellularity_of_separated g hr fun f k hne ↦ ?_
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  rw [dist_eq_norm]
  have h := hs (f i) (k i) hi
  rw [dist_eq_norm] at h
  exact h.trans (lp.norm_apply_le_norm ENNReal.top_ne_zero (g f - g k) i)

variable [NormedSpace ℝ E]

/-- Binary words already give the power-set lower bound. -/
theorem two_power_le_density_lInfty [Nontrivial E] :
    2 ^ lift.{v} #I ≤ density ℓ^∞(I, E) := by
  obtain ⟨a, ha⟩ := exists_norm_eq E (show (0 : ℝ) ≤ 1 from zero_le_one)
  let x (i : ULift.{v} Bool) : E := if i.down then a else 0
  have h (i : ULift.{v} Bool) : ‖x i‖ ≤ 1 := by cases i with | up i => cases i <;> simp [x, ha]
  have hs (i j) (hne : i ≠ j) : 1 ≤ dist (x i) (x j) := by
    rcases i with ⟨i⟩
    rcases j with ⟨j⟩
    cases i <;> cases j <;> simp_all [x]
  simpa only [mk_uLift, mk_bool, lift_ofNat] using power_le_density_lInfty I x h zero_lt_one hs

/-- Density lower bound over an infinite index set. -/
theorem density_lInfty_ge [Infinite I] [Nontrivial E] :
    lift.{u} (density E) ^ lift.{v} #I ≤ density ℓ^∞(I, E) := by
  by_cases hi : FiniteDimensional ℝ E
  · let : ProperSpace E := FiniteDimensional.proper ℝ E
    rw [density_eq_aleph0_iff.mpr (inferInstance : SeparableSpace E), lift_aleph0]
    have h : ℵ₀ ≤ lift.{v} #I := aleph0_le_lift.mpr (aleph0_le_mk I)
    exact (power_le_power_right aleph0_le_continuum).trans
      (by rw [← two_power_aleph0, ← Cardinal.power_mul, aleph0_mul_eq h]
          exact two_power_le_density_lInfty I)
  obtain ⟨x, hx, hs⟩ := exists_separated_unit_family hi (mk_out (density E)).le
    (show (1 / 2 : ℝ) < 1 by norm_num)
  simpa only [mk_out] using power_le_density_lInfty I x (fun i ↦ (hx i).le) (by norm_num) hs

end TopologyByExample.Banach
