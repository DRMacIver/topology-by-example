/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Energy

/-!
# Separation of vectors by third differences

For a transitive non-Hilbert norm, distinct vectors have distinct
third differences, for every positive exponent.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ}

theorem SphereTransitive.innerProductSpaceable_of_vanish (ht : SphereTransitive E)
    (hp : 0 < p) {c : E} (hc : c ≠ 0) (h : ∀ x y, third (energy p) x y c = 0) :
    InnerProductSpaceable E := by
  apply innerProductSpaceable_of_third hp
  intro x y z
  by_cases hz : z = 0
  · rw [hz, third_zero (energy_zero hp)]
  let r := ‖c‖ / ‖z‖
  have hr : 0 < r := div_pos (norm_pos_iff.mpr hc) (norm_pos_iff.mpr hz)
  have hn : ‖r • z‖ = ‖c‖ := by
    rw [norm_smul, Real.norm_of_nonneg hr.le, div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hz)]
  obtain ⟨g, hg⟩ := ht.move hn
  have he := h (g (r • x)) (g (r • y))
  rw [← hg, third_isometry, third_smul] at he
  exact (mul_eq_zero.mp he).resolve_left
    (Real.rpow_pos_of_pos (abs_pos.mpr hr.ne') p).ne'

theorem SphereTransitive.separates (ht : SphereTransitive E) (hE : ¬ InnerProductSpaceable E)
    (hp : 0 < p) (u v : E)
    (h : ∀ x y, third (energy p) x y u = third (energy p) x y v) : u = v := by
  by_contra hn
  exact hE (ht.innerProductSpaceable_of_vanish hp (sub_ne_zero.mpr hn)
    (third_sub (energy_zero hp) h))

end TopologyByExample.Banach.Rotation
