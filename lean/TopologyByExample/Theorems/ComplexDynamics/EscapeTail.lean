/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.EscapeSums
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticEscapeRegion
import TopologyByExample.Theorems.ComplexDynamics.RightBranch

/-!
# Uniform bounds for the tails of escape sums

On a compact set of escaping pairs all sufficiently late sums avoid the closed
unit disc. On one of our sections this happens immediately after the prescribed sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Filter

namespace TopologyByExample

/-- The sums eventually miss the unit disc uniformly on compact sets. -/
theorem eventually_lt_norm_escapeSum {K : Set ↥(quadraticFilledJuliaGraphᶜ)} (hk : IsCompact K) :
    ∀ᶠ n : ℕ in atTop, ∀ x ∈ K, 1 < ‖(escapeSum n x).val‖ := by
  filter_upwards [InQuadraticEscapeRegion.eventually_on_compact continuous_subtypeVal.fst
    continuous_subtypeVal.snd hk (fun x _ ↦ x.property)] with n hn
  intro x hx
  have h := hn x hx
  change 1 < ‖(quadraticMap x.val.1)^[n] x.val.2 + (quadraticMap x.val.1)^[n+1] x.val.2‖
  rw [iterate_succ_apply']
  exact lt_trans (by norm_num : (1 : ℝ) < 4) (h.1.trans h.lt_sum)

namespace EscapeParabola

variable {p z : ℂ}

/-- The first subsequent sum grows linearly with the initial point. -/
theorem first_sum_large (hp : p ∈ TwoPunctures.region) (hz : radius p ≤ ‖z‖) :
    1 < ‖quadraticMap (parameter p z) z + (quadraticMap (parameter p z))^[2] z‖ := by
  have he : quadraticMap (parameter p z) z + (quadraticMap (parameter p z))^[2] z =
      p * (p + 2) - 2 * (p + 1) * z := by
    change z ^ 2 + (p - z ^ 2 - z) + ((z ^ 2 + (p - z ^ 2 - z)) ^ 2 + (p - z ^ 2 - z)) = _
    ring
  rw [he]
  have hg : firstLimit p < radius p :=
    lt_add_of_pos_of_le two_pos (le_max_of_le_left (le_max_right _ _))
  have hb : 2 * (p + 1) ≠ 0 := mul_ne_zero two_ne_zero (by
    rw [← sub_neg_eq_add p 1, sub_ne_zero]
    exact hp.2)
  have hh := (div_lt_iff₀ (norm_pos_iff.mpr hb)).mp (hg.trans_le hz)
  have hn := norm_sub_le (p * (p + 2)) (p * (p + 2) - 2 * (p + 1) * z)
  rw [sub_sub_cancel, norm_mul (2 * (p + 1))] at hn
  linarith

/-- Any iterate sufficiently large relative to the marked point has entered
the forward invariant escape region. -/
theorem in_escape_region (hz : radius p ≤ ‖z‖) {w : ℂ} (hw : 4 * ‖z‖ < ‖w‖) :
    InQuadraticEscapeRegion (parameter p z) w := by
  have h₂ : 2 ≤ ‖z‖ := le_trans (le_add_of_nonneg_right
    (le_max_of_le_left (le_max_of_le_left (norm_nonneg _)))) hz
  have h₁ := norm_sub_le (p - z ^ 2) z
  have h₀ := norm_sub_le p (z ^ 2)
  rw [norm_pow] at h₀
  unfold parameter
  exact ⟨by linarith, by
    nlinarith [(lt_radius p).trans_le hz, pow_lt_pow_left₀ hw (by positivity) (by decide : 2 ≠ 0)]⟩

/-- Every subsequent sum avoids the closed unit disc. -/
theorem later_sum_large (hp : p ∈ TwoPunctures.region) (hz : radius p ≤ ‖z‖)
    {i : ℕ} (hi : 0 < i) :
    1 < ‖(quadraticMap (parameter p z))^[i] z + (quadraticMap (parameter p z))^[i+1] z‖ := by
  have h₂ : 2 ≤ ‖z‖ := le_trans (le_add_of_nonneg_right
    (le_max_of_le_left (le_max_of_le_left (norm_nonneg _)))) hz
  have h₃ := third_large hp hz
  have hu {n : ℕ} (hn : 4 * ‖z‖ < ‖(quadraticMap (parameter p z))^[n] z‖) (hn' : n ≤ i) :
      1 < ‖(quadraticMap (parameter p z))^[i] z + (quadraticMap (parameter p z))^[i+1] z‖ := by
    have hi' := (in_escape_region hz hn).mono hn'
    rw [iterate_succ_apply']
    exact lt_trans (by norm_num : (1 : ℝ) < 4) (hi'.1.trans hi'.lt_sum)
  rcases lt_or_ge i 3 with ht | ht
  · interval_cases i
    · exact first_sum_large hp hz
    rcases lt_or_ge (4 * ‖z‖) ‖(quadraticMap (parameter p z))^[2] z‖ with hm | hm
    · exact hu hm le_rfl
    have ha := norm_sub_le
      ((quadraticMap (parameter p z))^[2] z + (quadraticMap (parameter p z))^[3] z)
      ((quadraticMap (parameter p z))^[2] z)
    rw [add_sub_cancel_left] at ha
    change 1 < ‖(quadraticMap (parameter p z))^[2] z + (quadraticMap (parameter p z))^[3] z‖
    linarith
  exact hu (by linarith) ht

end EscapeParabola

open EscapeParabola

/-- The section for time `n` is already clear of the unit disc for every
sum read at a later time. -/
theorem lt_norm_escapeSumSection {i n : ℕ} (h : n < i) (p : TwoPunctures.Space) :
    1 < ‖(escapeSum i (escapeSumSection n p)).val‖ := by
  let c := parameter p.val (radius p.val)
  let z := (quadraticRightBranch c)^[n] (radius p.val)
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h.le
  change 1 < ‖(quadraticMap c)^[n+j] z + (quadraticMap c)^[n+j+1] z‖
  rw [add_assoc, Nat.add_comm n j, Nat.add_comm n (j + 1), iterate_add_apply, iterate_add_apply,
    show (quadraticMap c)^[n] z = radius p.val from
      (rightInverse_quadraticRightBranch c).iterate n _]
  refine later_sum_large p.property ?_ (by omega : 0 < j)
  rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (radius_pos _)]

end TopologyByExample
