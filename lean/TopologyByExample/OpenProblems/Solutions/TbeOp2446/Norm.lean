/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Topology.Instances.AddCircle.Real

/-!
# Norm facts on the additive unit circle

On `UnitAddCircle = ℝ / ℤ` the norm `‖x‖` is the distance from a representative to the nearest
integer. We record that `‖n • x‖ = |n| * ‖x‖` as soon as `|n| * ‖x‖ ≤ 1 / 2`, that the
`c`-torsion of the circle is countable for `c ≠ 0`, and that a sequence of multiples `u n • x`
tending to `0` forces `c • x = 0` when `u n = c` infinitely often.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CharacterizedFSigma

/-- The period `1` of `UnitAddCircle` is positive (scoped to this development). -/
scoped instance fact_zero_lt_one_real : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩

/-- Every point of the unit circle has a representative of absolute value its norm. -/
theorem exists_coe_eq_abs_eq_norm (x : UnitAddCircle) :
    ∃ t : ℝ, (t : UnitAddCircle) = x ∧ |t| = ‖x‖ := by
  obtain ⟨s, rfl⟩ := QuotientAddGroup.mk_surjective x
  refine ⟨s - round s, ?_, ?_⟩
  · have h : ((round s : ℝ) : UnitAddCircle) = 0 :=
      (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨round s, by simp⟩
    change ((s - round s : ℝ) : UnitAddCircle) = (s : UnitAddCircle)
    rw [AddCircle.coe_sub, h, sub_zero]
  · change |s - round s| = ‖((s : ℝ) : UnitAddCircle)‖
    rw [UnitAddCircle.norm_eq]

/-- On the unit circle, `‖n • x‖ = |n| * ‖x‖` when `|n| * ‖x‖ ≤ 1 / 2`. -/
theorem norm_zsmul_eq_of_le {n : ℤ} {x : UnitAddCircle} (h : |(n : ℝ)| * ‖x‖ ≤ 1 / 2) :
    ‖n • x‖ = |(n : ℝ)| * ‖x‖ := by
  obtain ⟨t, rfl, ht⟩ := exists_coe_eq_abs_eq_norm x
  rw [← ht] at h ⊢
  rw [← AddCircle.coe_zsmul, zsmul_eq_mul, ← abs_mul]
  refine (AddCircle.norm_coe_eq_abs_iff (p := (1 : ℝ)) one_ne_zero).2 ?_
  rw [abs_mul]; simpa using h

/-- On the unit circle, `‖k • x‖ = k * ‖x‖` when `k * ‖x‖ ≤ 1 / 2`. -/
theorem norm_nsmul_eq_of_le {k : ℕ} {x : UnitAddCircle} (h : (k : ℝ) * ‖x‖ ≤ 1 / 2) :
    ‖k • x‖ = k * ‖x‖ := by
  have h' : |((k : ℤ) : ℝ)| * ‖x‖ ≤ 1 / 2 := by simpa using h
  simpa using norm_zsmul_eq_of_le h'

/-- The upper bound `‖n • x‖ ≤ |n| * ‖x‖`. -/
theorem norm_zsmul_le_abs (n : ℤ) (x : UnitAddCircle) : ‖n • x‖ ≤ |(n : ℝ)| * ‖x‖ := by
  simpa [Int.norm_eq_abs] using norm_zsmul_le n x

/-- For `c ≠ 0`, the `c`-torsion of the unit circle is countable. -/
theorem countable_zsmul_eq_zero {c : ℤ} (hc : c ≠ 0) :
    {x : UnitAddCircle | c • x = 0}.Countable := by
  refine (countable_range fun k : ℤ => (((k : ℝ) / c : ℝ) : UnitAddCircle)).mono ?_
  intro x hx
  obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective x
  change c • ((t : ℝ) : UnitAddCircle) = 0 at hx
  rw [← AddCircle.coe_zsmul, AddCircle.coe_eq_zero_iff] at hx
  obtain ⟨k, hk⟩ := hx
  refine ⟨k, ?_⟩
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc
  simp only [zsmul_eq_mul, mul_one] at hk
  change (((k : ℝ) / c : ℝ) : UnitAddCircle) = ((t : ℝ) : UnitAddCircle)
  rw [hk, mul_div_cancel_left₀ _ hc']

/-- If `u n • x → 0` and `u n = c` for infinitely many `n`, then `c • x = 0`. -/
theorem zsmul_eq_zero_of_tendsto {u : ℕ → ℤ} {c : ℤ} {x : UnitAddCircle}
    (hx : Tendsto (fun n => u n • x) atTop (𝓝 0)) (hc : {n | u n = c}.Infinite) :
    c • x = 0 := by
  refine norm_le_zero_iff.1 (le_of_forall_pos_le_add fun ε hε => ?_)
  have hev : ∀ᶠ n in atTop, ‖u n • x‖ < ε := by
    simpa [dist_zero_right] using (Metric.tendsto_nhds.1 hx) ε hε
  obtain ⟨n, hn, hn'⟩ := ((Nat.frequently_atTop_iff_infinite.2 hc).and_eventually hev).exists
  rw [zero_add, ← hn]
  exact hn'.le

end TopologyByExample.CharacterizedFSigma
