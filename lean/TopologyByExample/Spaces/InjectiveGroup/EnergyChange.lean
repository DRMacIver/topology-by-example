/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Delta
import Mathlib.Tactic.Linarith

/-!
# Uniform control of the refinement energies

Differences of squares and the estimate for the increments give a single
modulus for the sum of all changes, independent of the prefix length.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section
namespace Cylinder

variable {B : Base}

theorem sq_change (x y : ℝ) {t : ℝ} (ht : 0 < t) :
    x ^ 2 - y ^ 2 ≤ t * x ^ 2 + t⁻¹ * (x - y) ^ 2 := by
  rw [inv_mul_eq_div, ← sub_le_iff_le_add', le_div_iff₀ ht]
  nlinarith only [sq_nonneg (t * x - (x - y)), mul_nonneg ht.le (sq_nonneg (x - y))]

theorem energy_change (f g : Cylinder B) (i : ℕ) {t : ℝ} (ht : 0 < t) :
    f.energy i - g.energy i ≤ t * f.energy i + t⁻¹ * f.variation g i := by
  rw [energy_eq, energy_eq, variation, ← B.total.sub, ← B.total.scale, ← B.total.scale,
    ← B.total.add]
  refine B.total.mono (a := -1) (b := t * 1 + t⁻¹ * 4) ?_ ?_ fun x ↦ sq_change _ _ ht
  · intro x
    linarith only [(f.delta_mem i x).1, (g.delta_mem i x).2]
  · intro x
    apply add_le_add (mul_le_mul_of_nonneg_left (f.delta_mem i x).2 ht.le)
    apply mul_le_mul_of_nonneg_left _ (inv_pos.mpr ht).le
    nlinarith only [(f.delta_mem i x).2, (g.delta_mem i x).2,
      sq_nonneg (f.delta i x + g.delta i x)]

theorem abs_energy_change (f g : Cylinder B) (i : ℕ) {t : ℝ} (ht : 0 < t) :
    |f.energy i - g.energy i| ≤ t * (f.energy i + g.energy i) + t⁻¹ * f.variation g i := by
  have he : g.variation f i = f.variation g i :=
    B.total.congr fun x ↦ sub_sq_comm _ _
  rw [abs_sub_le_iff]
  constructor
  · exact (energy_change f g i ht).trans (add_le_add_left
      (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (g.energy_mem i).1) ht.le) _)
  · rw [← he]
    exact (energy_change g f i ht).trans (add_le_add_left
      (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (f.energy_mem i).1) ht.le) _)

theorem sum_abs_energy_change (f g : Cylinder B) {m : ℕ} (hf : f.length ≤ m)
    (hg : g.length ≤ m) {t : ℝ} (ht : 0 < t) :
    ∑ i ∈ Finset.range m, |f.energy i - g.energy i| ≤ t * (1 + 1) + t⁻¹ * dist f g := by
  apply (Finset.sum_le_sum fun i _ ↦ f.abs_energy_change g i ht).trans
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_add_distrib]
  exact add_le_add (mul_le_mul_of_nonneg_left (add_le_add
    (f.energy_sum_le m) (g.energy_sum_le m)) ht.le)
    (mul_le_mul_of_nonneg_left (f.sum_variation g hf hg) (inv_pos.mpr ht).le)

end Cylinder
end
end TopologyByExample.InjectiveGroup
