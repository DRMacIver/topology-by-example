/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Shifts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Homeomorphisms from horizontal slides

Each horizontal interval is preserved as a set and mapped
bijectively to itself. Compactness gives continuity of the inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ} {r : ℝ} (hr : |r| ≤ 1)

/-- The height is invariant. -/
theorem v_slide (p : Space E) : v (slide hr p) = v p :=
  congrArg (fun b ↦ b.2.2) (base_slide hr p)

/-- The underlying interval map. -/
theorem t_slide (p : Space E) : t (slide hr p) = shift (weight r (v p)) (t p) :=
  congrArg Prod.fst (base_slide hr p)

/-- The slide is one-to-one. -/
theorem slide_injective (E : Set ℝ) : Injective (slide (E := E) hr) := by
  intro p q he
  have hv : v p = v q := (v_slide hr p).symm.trans ((congrArg v he).trans (v_slide hr q))
  by_cases h : 0 < v p
  · have hb := congrArg base he
    rw [base_slide, base_slide, hv] at hb
    obtain ⟨ht, hu⟩ := Prod.mk.inj hb
    exact eq_of_base h (Prod.ext ((strict_shift (weight_lt hr (le_v q))).injective ht)
      (Prod.ext (Prod.mk.inj hu).1 hv))
  have hp : v p ≤ 1 / 2 := by linarith
  rw [slide_fixed hr p hp, slide_fixed hr q (hv ▸ hp)] at he
  exact he

/-- Each horizontal interval maps onto itself. -/
theorem slide_surjective (E : Set ℝ) : Surjective (slide (E := E) hr) := by
  intro p
  by_cases hp : 0 < v p
  · obtain ⟨c, hc, he⟩ := shift_onto (weight r (v p)) (abs_t p)
    let q := up E (c, u p, v p) ⟨hc, abs_u _, le_v _⟩
    refine ⟨q, Eq.symm (eq_of_base hp ?_)⟩
    rw [base_slide]
    exact Prod.ext he.symm rfl
  exact ⟨p, slide_fixed hr _ (by linarith)⟩

/-- The homeomorphism associated to a slide parameter. -/
noncomputable def motion (E : Set ℝ) : Space E ≃ₜ Space E :=
  (continuous_slide hr E).homeoOfEquivCompactToT2
    (f := Equiv.ofBijective (slide hr) ⟨slide_injective hr _, slide_surjective hr _⟩)

/-- The slide preserves height. -/
theorem v_motion (p : Space E) : v (motion hr E p) = v p := v_slide hr p

/-- At height one the shift coefficient is exactly half the parameter. -/
theorem t_motion (p : Space E) (hp : v p = 1) :
    t (motion hr E p) = shift (r / 2) (t p) := by
  rw [show motion hr E p = slide hr p from rfl, t_slide, hp, weight]
  norm_num
  ring_nf

end TopologyByExample.LuzinResolution
