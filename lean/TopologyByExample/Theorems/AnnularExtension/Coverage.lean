/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Annulus
import Mathlib.Tactic.Linarith

/-!
# Coverage of a punctured ball using radial paths

A closed set avoiding boundary points in a punctured ball covers every
radius in it provided it comes close enough to one point on each ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A closed set with no boundary points in the punctured ball of radius
seven contains that ball if it meets every small ball centred at radius six. -/
theorem cover_punctured {C : Set E} (hc : IsClosed C)
    (hi : ∀ y, y ≠ 0 → ‖y‖ < 7 → y ∈ C → C ∈ 𝓝 y)
    (hs : ∀ x : E, ‖x‖ = 6 → (ball x (1 / 5) ∩ C).Nonempty)
    {y : E} (hy : y ≠ 0) (hy' : ‖y‖ < 7) : y ∈ C := by
  let v : E := ‖y‖⁻¹ • y
  have hy₀ := norm_pos_iff.mpr hy
  have hv : ‖v‖ = 1 := by
    rw [show v = ‖y‖⁻¹ • y from rfl, norm_smul, Real.norm_eq_abs,
      abs_of_pos (inv_pos.mpr hy₀), inv_mul_cancel₀ hy₀.ne']
  let ray (t : ℝ) := t • v
  have hr {t : ℝ} (ht : 0 < t) : ‖ray t‖ = t := by
    simp only [ray, norm_smul, Real.norm_eq_abs, abs_of_pos ht, hv, mul_one]
  have h₆ : ‖ray 6‖ = 6 := hr (by norm_num)
  have hball : ball (ray 6) (1 / 5) ⊆ C := by
    refine subset_of_clopen (convex_ball _ _).isPreconnected hc ?_ (hs _ h₆)
    intro z hz
    have hb := near_norm (mem_ball.mp hz)
    exact hi z (norm_pos_iff.mp (by linarith)) (by linarith)
  have hray : ray '' Ioo 0 7 ⊆ C := by
    refine subset_of_clopen (isPreconnected_Ioo.image ray
      (continuous_id.smul continuous_const).continuousOn) hc ?_
      ⟨ray 6, ⟨6, by norm_num, rfl⟩, hball (mem_ball_self (by norm_num))⟩
    rintro z ⟨t, ht, rfl⟩
    exact hi _ (norm_pos_iff.mp ((hr ht.1).symm ▸ ht.1)) ((hr ht.1).trans_lt ht.2)
  refine hray ⟨‖y‖, ⟨hy₀, hy'⟩, ?_⟩
  simp only [ray, v, smul_smul, mul_inv_cancel₀ hy₀.ne', one_smul]

end TopologyByExample.FixedPointIndex.CollarFill
