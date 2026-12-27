/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Scale
public import TopologyByExample.Spaces.HalfSolenoid.Quotient

/-!
# Circle surjections through the collapsed space

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

/-- The solenoid point adjusted from the limiting to the approximate height. -/
def adjust (n : ℕ) (p : Pair) : S :=
  base p * turn ((approx n (point p)).val - (ht p).val)

@[fun_prop]
theorem continuous_adjust (n) : Continuous (adjust n) :=
  continuous_base.mul (continuous_turn.comp
    ((continuous_subtypeVal.comp ((continuous_approx n).comp continuous_point)).sub
      (continuous_subtypeVal.comp continuous_ht)))

theorem first_adjust (n p) : charAt 0 (adjust n p) = angle (approx n (point p)) := by
  rw [adjust, char_mul, char_zero_turn, compatible, angle_sub, mul_div_cancel]

theorem adjust_seam (n) {p} (h : charAt 0 (base p) = 1) : adjust n p = base p := by
  have he : approx n (point p) = ht p := by
    rcases (seam p).mp h with he | he
    · exact (end_zero n he).trans he.symm
    · exact (end_one n he).trans he.symm
  rw [adjust, he, sub_self, turn_zero, mul_one]

theorem adjust_onto (n) : Surjective (adjust n) := by
  intro s
  obtain ⟨t, ht⟩ := angle_surj (charAt 0 s)
  obtain ⟨x, hx⟩ := approx_onto n t
  let r := t.val - (ArcFibres.height x).val
  have e : charAt 0 (s / turn r) = angle (ArcFibres.height x) := by
    unfold r
    rw [char_div, ← ht, char_zero_turn, angle_sub, div_div_cancel]
  refine ⟨⟨(s / turn r, x), e⟩, ?_⟩
  change s / turn r * turn ((approx n x).val - (ArcFibres.height x).val) = s
  rw [hx]
  exact div_mul_cancel _ _

theorem approx_map (n : ℕ) :
    ∃ f : C(Space, Circle), Surjective f ∧ ∀ p, f (collapse p) = charAt (n + 1) (adjust n p) := by
  obtain ⟨f, he⟩ := descend (charAt (n + 1) ∘ adjust n)
    ((charAt (n + 1)).continuous.comp (continuous_adjust n)) (by
      intro p q hb hp
      simp only [comp_apply, adjust_seam n hp,
        adjust_seam n (show charAt 0 (base q) = 1 by rwa [← hb]), hb])
  refine ⟨f, ?_, he⟩
  intro z
  obtain ⟨s, hs⟩ := char_onto (n + 1) z
  obtain ⟨p, rfl⟩ := adjust_onto n s
  exact ⟨collapse p, (he p).trans hs⟩

end TopologyByExample.HalfSolenoid
