/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesOpenOrder

/-!
# Localizing a rational affine contraction between gaps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.JonesGraph.Example

variable {A : Example}

/-- Extend a contraction on a closed interval to an increasing homeomorphism
which fixes the outside of a slightly larger interval. -/
theorem splice (h : Linear A.graph) {a b c d z : ℝ} (hab : a < b) (hbc : b < c) (hcd : c < d)
    {r : ℚ} (hr : 0 < r) (hr' : (r : ℝ) ≤ 1) (hb : b ≤ z + r * b) (hc : z + r * c ≤ c) :
    ∃ e : A.graph ≃ₜ A.graph, (∀ p, A.axis p ∉ Ioo a d → e p = p) ∧
      ∀ p, A.axis p ∈ Icc b c → e p = A.lift (fun x ↦ z + r * x) p := by
  obtain ⟨R, hR⟩ := exists_rat_gt (max 1 (max ((c - a) / (b - a)) ((d - b) / (d - c))))
  have hR₁ := (le_max_left _ _).trans_lt hR
  have hR₀ : 0 < (R : ℝ) := zero_lt_one.trans hR₁
  have hR' : 0 < R := by exact_mod_cast hR₀
  have hL := (div_lt_iff₀ (sub_pos.mpr hab)).mp
    (((le_max_left _ _).trans (le_max_right _ _)).trans_lt hR)
  have hM := (div_lt_iff₀ (sub_pos.mpr hcd)).mp
    (((le_max_right _ _).trans (le_max_right _ _)).trans_lt hR)
  let q (x : ℝ) := z + r * x
  let L (x : ℝ) := a - R * a + R * x
  let M (x : ℝ) := d - R * d + R * x
  have hr₀ : 0 < (r : ℝ) := by exact_mod_cast hr
  have hl : A.Rising L := Rising.affine h _ hR'
  have hm : A.Rising M := Rising.affine h _ hR'
  have hq : A.Rising q := Rising.affine h z hr
  have hi := Rising.ident A
  obtain ⟨e, he⟩ := ((hq.lower (hi.upper hl)).upper (hi.lower hm)).acts
  refine ⟨e, fun p hp ↦ A.axis.injective ?_, fun p hp ↦ A.axis.injective ?_⟩
  · rw [he]
    generalize A.axis p = x at *
    change max (min (q x) (max x (L x))) (min x (M x)) = x
    rcases not_and_or.mp hp with hx | hx
    · have hlx : L x ≤ x := by
        unfold L
        nlinarith
      have hqx : x ≤ q x := by
        unfold q
        nlinarith
      rw [max_eq_left hlx, min_eq_right hqx, max_eq_left (min_le_left _ _)]
    have hmx : x ≤ M x := by
      unfold M
      nlinarith
    have hqx : q x ≤ x := by
      unfold q
      nlinarith
    rw [min_eq_left hmx, max_eq_right ((min_le_left _ _).trans hqx)]
  rw [he, A.axis_lift]
  generalize A.axis p = x at *
  change max (min (q x) (max x (L x))) (min x (M x)) = q x
  obtain ⟨hx, hy⟩ := hp
  have hxl : q x ≤ L x := by
    unfold q L
    nlinarith
  have hxm : M x ≤ q x := by
    unfold q M
    nlinarith
  rw [min_eq_left (hxl.trans (le_max_right _ _)), max_eq_left ((min_le_right _ _).trans hxm)]

end TopologyByExample.JonesGraph.Example
