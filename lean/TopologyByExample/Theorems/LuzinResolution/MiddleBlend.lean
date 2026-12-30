/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleCone
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Contracting the parabolic region

The height contracts linearly and the horizontal coordinates
quadratically. This respects both the prism and the inequalities
needed at a possible tip.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

namespace Pointed

open scoped unitInterval

variable {E : Set ℝ}

/-- The convex combination giving weight `w` to `a`. -/
noncomputable def mix (w a b : ℝ) := w * a + (1 - w) * b

variable {w : ℝ} {p q : Space E}

private theorem abs_mix (hw : w ∈ I) {a b A B : ℝ} (ha : |a| ≤ A) (hb : |b| ≤ B) :
    |mix w a b| ≤ mix w A B := by
  unfold mix
  apply (abs_add_le _ _).trans
  rw [abs_mul, abs_mul, abs_of_nonneg hw.1, abs_of_nonneg (sub_nonneg.mpr hw.2)]
  exact add_le_add (mul_le_mul_of_nonneg_left ha hw.1)
    (mul_le_mul_of_nonneg_left hb (sub_nonneg.mpr hw.2))

/-- Horizontal interpolation runs with squared weight. -/
noncomputable def blend (w : ℝ) (p q : Space E) : Box :=
  (mix (w^2) (t p) (t q), mix (w^2) (u p) (u q), mix w (v p) (v q))

theorem good_blend (hw : w ∈ I) (hp : Near q p) : Good (blend w p q) := by
  have hw' : w^2 ≤ w := by simpa [sq] using mul_le_mul_of_nonneg_left hw.2 hw.1
  have hs : w^2 ∈ I := ⟨sq_nonneg _, hw'.trans hw.2⟩
  refine ⟨(abs_mix hs (abs_t p) (abs_t q)).trans ?_,
    (abs_mix hs (abs_u p) (abs_u q)).trans ?_, ?_⟩
  · unfold mix
    linarith
  · change mix (w^2) (v p) (v q) ≤ mix w (v p) (v q)
    unfold mix
    linarith [mul_nonneg (sub_nonneg.mpr hw') (sub_nonneg.mpr hp.1)]
  change mix w (v p) (v q) ≤ 1
  unfold mix
  linarith [mul_le_mul_of_nonneg_left (le_v p) hw.1,
    mul_le_mul_of_nonneg_left (le_v q) (sub_nonneg.mpr hw.2)]

private theorem displacement (hw : w ∈ I) {a b v₁ v₂ : ℝ}
    (ha : |a - b| ≤ 2 * v₁ ^ 2) (hv : 0 ≤ v₁) (hv' : 0 ≤ v₂) :
    |mix (w^2) a b - b| ≤ 2 * (mix w v₁ v₂) ^ 2 := by
  have hl : w * v₁ ≤ mix w v₁ v₂ :=
    le_add_of_nonneg_right (mul_nonneg (sub_nonneg.mpr hw.2) hv')
  rw [show mix (w^2) a b - b = w^2 * (a - b) by unfold mix; ring,
    abs_mul, abs_of_nonneg (sq_nonneg _)]
  apply (mul_le_mul_of_nonneg_left ha (sq_nonneg _)).trans
  rw [show w^2 * (2 * v₁^2) = 2 * (w * v₁)^2 by ring]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (mul_nonneg hw.1 hv) hl 2) (by norm_num)

theorem blend_near (hw : w ∈ I) (hp : Near q p) :
    Near q (up E (blend w p q) (good_blend hw hp)) := by
  refine ⟨?_, displacement hw hp.2.1 (nonneg_v p) (nonneg_v q),
    displacement hw hp.2.2 (nonneg_v p) (nonneg_v q)⟩
  change v q ≤ mix w (v p) (v q)
  unfold mix
  linarith [mul_le_mul_of_nonneg_left hp.1 hw.1]

end Pointed

end Midpoint

end TopologyByExample.LuzinResolution
