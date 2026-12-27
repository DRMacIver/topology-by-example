/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenI0.Approximation
import Mathlib.Tactic.Linarith

/-!
# One step in gluing character approximations

To approximate a product `ab`, start with `Q` approximating `a` on the
union, and `L`, `M` approximating `a`, `b` on its two parts respectively.
The expression `bL + (Q-L)M` uses the small-frequency approximations on
the two parts without having to form a separator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section

namespace Trig

/-- One step of the construction. -/
def bridge (t : Circle) (Q L M : Trig) : Trig :=
  ((atom t).mul L).append ((Q.append (L.scale (-1))).mul M)

theorem bridge_inside {V W D : Set Circle} {t : Circle} {Q L M : Trig}
    (ht : t ∈ V) (hq : Q.Inside V) (hl : L.Inside W) (hm : M.Inside W)
    (hw : W ⊆ V) (h : ∀ x ∈ V, ∀ y ∈ W, x * y ∈ D) :
    (bridge t Q L M).Inside D :=
  ((inside_atom ht).mul hl h).append ((hq.append ((hl.mono hw).scale _)).mul hm h)

theorem bridge_mass (t : Circle) (Q L M : Trig) {A C D : ℝ}
    (hq : Q.mass ≤ A) (hl : L.mass ≤ C) (hm : M.mass ≤ D) :
    (bridge t Q L M).mass ≤ C + (A + C) * D := by
  simp only [bridge, mass_append, mass_mul, mass_scale, mass_atom, norm_neg, norm_one, one_mul]
  exact add_le_add hl (mul_le_mul (add_le_add hq hl) hm M.mass_nonneg
    ((add_nonneg Q.mass_nonneg L.mass_nonneg).trans (add_le_add hq hl)))

theorem bridge_error (t : Circle) (Q L M : Trig) (n : ℤ) (a : ℂ) :
    ‖a * wave t n - (bridge t Q L M).eval n‖ ≤
      ‖a - Q.eval n‖ + ‖Q.eval n - L.eval n‖ * ‖wave t n - M.eval n‖ := by
  have he : a * wave t n - (bridge t Q L M).eval n =
      (a - Q.eval n) * wave t n + (Q.eval n - L.eval n) * (wave t n - M.eval n) := by
    rw [bridge, eval_append, eval_mul, eval_mul, eval_append, eval_scale, eval_atom]
    ring
  rw [he]
  exact (norm_add_le _ _).trans_eq (by rw [norm_mul, norm_wave, mul_one, norm_mul])

theorem bridge_bound (t : Circle) (Q L M : Trig) (n : ℤ) (a : ℂ) {A C D η : ℝ}
    (hq : Q.mass ≤ A) (hl : L.mass ≤ C) (hm : M.mass ≤ D) (he : 0 ≤ η)
    (h : ‖a - Q.eval n‖ ≤ η) (h' : ‖a - L.eval n‖ ≤ η ∨ ‖wave t n - M.eval n‖ ≤ η) :
    ‖a * wave t n - (bridge t Q L M).eval n‖ ≤ (1 + 2 * (1 + D) + (A + C)) * η := by
  apply (bridge_error _ _ _ _ _ _).trans
  have hq' := (Q.norm_eval_le n).trans hq
  have hl' := (L.norm_eval_le n).trans hl
  have hm' := (M.norm_eval_le n).trans hm
  have hq0 := Q.mass_nonneg.trans hq
  have hl0 := L.mass_nonneg.trans hl
  have hm0 := M.mass_nonneg.trans hm
  rcases h' with h' | h'
  · have h₁ := norm_sub_le_norm_sub_add_norm_sub (Q.eval n) a (L.eval n)
    rw [norm_sub_rev _ a] at h₁
    have h₂ := norm_sub_le (wave t n) (M.eval n)
    rw [norm_wave] at h₂
    have hh := mul_le_mul (h₁.trans (add_le_add h h')) (h₂.trans (add_le_add_right hm' _))
      (norm_nonneg _) (add_nonneg he he)
    nlinarith only [hh, h, mul_nonneg (add_nonneg hq0 hl0) he]
  · have h₁ := (norm_sub_le (Q.eval n) (L.eval n)).trans (add_le_add hq' hl')
    have hh := mul_le_mul h₁ h' (norm_nonneg _) (add_nonneg hq0 hl0)
    nlinarith only [hh, h, mul_nonneg (add_nonneg zero_le_one hm0) he]

end Trig
end
end TopologyByExample.OpenI0
