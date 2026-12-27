/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphStretch
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Strong two-homogeneity of additive Jones graphs

Move the first point to zero and the second to the positive
half-line. Stretching at a suitable threshold then moves the
second point arbitrarily far to the right.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Example

variable {A : Example} {x y : A.graph}

theorem normalize_pair (h : Linear A.graph) (hne : x ≠ y) :
    ∃ e : A.graph ≃ₜ A.graph, A.axis (e x) = 0 ∧ 0 < A.axis (e y) := by
  obtain ⟨t, ht⟩ := translate h (-A.axis x)
  have hx : A.axis (t x) = 0 := (ht x).trans (neg_add_cancel _)
  have hy : A.axis (t y) ≠ 0 := fun he ↦ hne (t.injective (A.axis.injective (hx.trans he.symm)))
  rcases lt_or_gt_of_ne hy with hl | hl
  · obtain ⟨r, hr⟩ := negate h
    exact ⟨t.trans r, (hr (t x)).trans (by simp only [hx, neg_zero]),
      (neg_pos.mpr hl).trans_eq (hr _).symm⟩
  exact ⟨t, hx, hl⟩

theorem shift_right (h : Linear A.graph) (hx : A.axis x = 0)
    (hy : 0 < A.axis y) {b : ℝ} (hb : 0 < b) :
    ∃ e : A.graph ≃ₜ A.graph, A.axis (e x) = 0 ∧ A.axis (e y) = A.axis y + b := by
  obtain ⟨r, hr⟩ := exists_rat_gt (b / A.axis y + 1)
  have hr' : 0 < (r : ℝ) - 1 := by linarith [div_pos hb hy]
  have hr₀ : (0 : ℚ) < r := by exact_mod_cast (show (0 : ℝ) < r by linarith)
  let s := b / ((r : ℝ) - 1)
  have hs : 0 < s := div_pos hb hr'
  have he : s < A.axis y := by
    rw [show s = b / ((r : ℝ) - 1) from rfl, div_lt_iff₀ hr']
    have ht : b / A.axis y < (r : ℝ) - 1 := by linarith
    rw [mul_comm]
    exact (div_lt_iff₀ hy).mp ht
  have hv : (r : ℝ) * s - s = b := by
    rw [← sub_one_mul, mul_div_cancel₀ _ hr'.ne']
  obtain ⟨e, hm⟩ := acts_stretch h hr₀ s
  exact ⟨e, by rw [hm, hx, stretch, ite_eq_left hs.le, mul_zero],
    by rw [hm, stretch, ite_eq_right he.not_ge, hv, add_comm]⟩

theorem strongly_two (h : Linear A.graph) : StronglyTwoHomogeneousSpace A.graph := by
  constructor
  intro x y u v hxy huv
  obtain ⟨f, hx, hy⟩ := normalize_pair h hxy
  obtain ⟨g, hu, hv⟩ := normalize_pair h huv
  obtain ⟨r, hr, hr'⟩ := shift_right h hx hy hv
  obtain ⟨s, hs, hs'⟩ := shift_right h hu hv hy
  refine ⟨(f.trans r).trans (g.trans s).symm, ?_, ?_⟩
  · exact ((g.trans s).symm_apply_eq).mpr (A.axis.injective (hr.trans hs.symm))
  exact ((g.trans s).symm_apply_eq).mpr
    (A.axis.injective (hr'.trans ((add_comm _ _).trans hs'.symm)))

end Example

end TopologyByExample.JonesGraph
