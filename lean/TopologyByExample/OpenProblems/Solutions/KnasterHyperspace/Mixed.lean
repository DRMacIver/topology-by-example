/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.SquareContinuum

/-!
# Subcontinua meeting both the ray and its limit

A connected compact set meeting both the ray and the core takes every intervening positive
height. It therefore contains a tail of the spiral and its limiting circle.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
noncomputable section

/-- The height coordinate in the ambient cube. Its zero set is the square. -/
def ht (x : X) : ℝ := x.val.1

lemma continuous_ht : Continuous ht :=
  continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)

lemma ht_nonneg (x : X) : 0 ≤ ht x := x.val.1.property.1

lemma ht_pos {x : X} (hx : x ∉ disk) : 0 < ht x := (ht_nonneg x).lt_of_ne' hx

/-- The circle in the square approached by the spiral as its height tends to zero. -/
def limitCircle : Set X := range (base ∘ circ)

lemma circ_periodic (s : ℝ) (n : ℕ) : circ (s + n * (2 * Real.pi)) = circ s := by
  ext i
  by_cases hi : i = 0 <;> simp [circ, hi, Real.sin_add_nat_mul_two_pi, Real.cos_add_nat_mul_two_pi]

lemma eq_of_ht_eq_pos {x y : X} (he : ht x = ht y) (hp : 0 < ht y) : x = y := by
  apply Subtype.ext
  apply Prod.ext (Subtype.ext he)
  have hy := y.property.resolve_left hp.ne'
  have hx := x.property.resolve_left (show (x.val.1 : ℝ) ≠ 0 from (he.symm ▸ hp).ne')
  change (x.val.1 : ℝ) = (y.val.1 : ℝ) at he
  rw [hx, hy, he]

/-! ### Subcontinua meeting both the square and the ray -/

/-- If a connected set meets both the square and a point of positive height, it contains the
unique spiral point at every intermediate positive height. -/
lemma mixed_contains_lower {K : Set X} (hc : IsPreconnected K) {d x z : X}
    (hd : d ∈ K) (hd0 : d ∈ disk) (hx : x ∈ K)
    (hz : 0 < ht z) (hZX : ht z ≤ ht x) : z ∈ K := by
  obtain ⟨w, hw, he⟩ := hc.intermediate_value hd hx continuous_ht.continuousOn
    ⟨show ht d ≤ ht z from (show ht d = 0 from hd0) ▸ hz.le, hZX⟩
  exact eq_of_ht_eq_pos he hz ▸ hw

/-- A closed connected set meeting the square and the ray contains their whole limit circle. For
each chosen phase, spiral points of that phase approach the corresponding point of the square.
-/
lemma mixed_contains_circle {K : Set X} (hc : IsPreconnected K) (hclosed : IsClosed K)
    {d x : X} (hd : d ∈ K) (hd0 : d ∈ disk) (hx : x ∈ K) (hx0 : x ∉ disk) :
    limitCircle ⊆ K := by
  rintro _ ⟨s, rfl⟩
  let phase (n : ℕ) : ℝ := s + n * (2 * Real.pi)
  have ha : Tendsto phase atTop atTop := by
    apply Filter.tendsto_atTop.2
    intro b
    filter_upwards [(Filter.Tendsto.atTop_mul_const (by positivity : 0 < 2 * Real.pi)
      (tendsto_natCast_atTop_atTop (R := ℝ))).eventually_ge_atTop (b - s)] with n hn
    change b ≤ s + n * (2 * Real.pi)
    linarith
  let p (n : ℕ) : X := ray (Real.toNNReal (phase n - 1))
  have H : ∀ᶠ n in atTop, (p n).val.2 = circ s ∧ ht (p n) = (phase n)⁻¹ := by
    filter_upwards [ha.eventually_ge_atTop 1] with n hn
    have hs : 0 ≤ phase n - 1 := by linarith
    constructor
    · change circ ((Real.toNNReal (phase n - 1) : ℝ) + 1) = circ s
      rw [Real.coe_toNNReal _ hs, sub_add_cancel]
      exact circ_periodic s n
    · change ((Real.toNNReal (phase n - 1) : ℝ) + 1)⁻¹ = _
      rw [Real.coe_toNNReal _ hs, sub_add_cancel]
  have hht : Tendsto (fun n => ht (p n)) atTop (𝓝 0) :=
    (tendsto_inv_atTop_zero.comp ha).congr' (H.mono fun _ hh => hh.2.symm)
  have hh : Tendsto p atTop (𝓝 (base (circ s))) := by
    apply tendsto_subtype_rng.mpr
    have hfst : Tendsto (fun n => (p n).val.1) atTop (𝓝 (0 : unitInterval)) :=
      tendsto_subtype_rng.mpr hht
    exact hfst.prodMk_nhds (tendsto_const_nhds.congr' (H.mono fun _ hh => hh.1.symm))
  apply hclosed.mem_of_tendsto hh
  filter_upwards [hht.eventually_le_const (ht_pos hx0)] with n hn
  exact mixed_contains_lower hc hd hd0 hx (by
    change 0 < ((Real.toNNReal (phase n - 1) : ℝ) + 1)⁻¹
    positivity) hn

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
