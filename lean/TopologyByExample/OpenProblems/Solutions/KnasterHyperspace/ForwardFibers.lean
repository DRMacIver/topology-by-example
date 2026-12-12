/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.Forward

/-!
# Fibers of the map from a cylinder to the spiral hyperspace

Projection onto the circle determines the length and start of the projected arc. The maximum
height distinguishes spiral intervals with the same projection.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems
open scoped NNReal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Knaster54.Winding
noncomputable section

/-- The phase of the trace, in turns. -/
def turns : Phase ≃+ C := AddCircle.equivAddCircle _ _ (by positivity) one_ne_zero

/-- The angular projection from the compactified winding ray to the circle measured in turns. -/
def phaseProjection (x : S) : C := turns (θ x)
/-- The starting angle and length in turns of the projected trace. The length is one minus the
cone radius. -/
def arcParams (p : S × unitInterval) : Params :=
  (turns (θ p.1 + ((max 0 ((p.2 : ℝ)⁻¹ - 1) : ℝ) : Phase)),
    ⟨1 - (p.2 : ℝ), sub_nonneg.mpr p.2.property.2, sub_le_self _ p.2.property.1⟩)

theorem trace_projection (p : S × unitInterval) (s : unitInterval) :
    phaseProjection (trace p s) = atAngle (arcParams p) s := by
  change turns (θ p.1 + ((offset p.2 s : ℝ) : Phase)) = _
  change turns (θ p.1 + (((max 0 ((p.2 : ℝ)⁻¹ - 1) + L p.2 * (s : ℝ)) : ℝ) : Phase)) =
    turns (θ p.1 + ((max 0 ((p.2 : ℝ)⁻¹ - 1) : ℝ) : Phase)) + (((1 - (p.2 : ℝ)) * (s : ℝ) : ℝ): C)
  rw [AddCircle.coe_add, ← add_assoc, map_add]
  congr 1
  simp only [turns, AddCircle.equivAddCircle_apply_mk, mul_one]
  congr 1
  unfold L
  field_simp [Real.pi_ne_zero]

theorem projected_forward (p : S × unitInterval) :
    phaseProjection '' (forward p).val.val = (param (arcParams p)).val.val := by
  by_cases h : p.2 = 0
  · rw [forward, ite_eq_left h]
    have hr : (arcParams p).2 = 1 := Subtype.ext (by simp [arcParams, h])
    obtain ⟨c, hc⟩ :=
        QuotientAddGroup.mk'_surjective (AddSubgroup.zmultiples (1 : ℝ)) (arcParams p).1
    have eq : arcParams p = ((c : C), 1) := Prod.ext hc.symm hr
    rw [eq, param_full]
    ext a
    exact ⟨fun _ => trivial, fun _ => ⟨edge (turns.symm a), ⟨_, rfl⟩, turns.apply_symm_apply a⟩⟩
  · rw [forward, ite_eq_right h]
    change phaseProjection '' range (trace p) = range (atAngle (arcParams p))
    ext a
    constructor
    · rintro ⟨_, ⟨s, rfl⟩, rfl⟩
      exact ⟨s, (trace_projection p s).symm⟩
    · rintro ⟨s, rfl⟩
      exact ⟨_, mem_range_self s, trace_projection p s⟩

theorem offset_zero_le (h s : unitInterval) : offset h 0 ≤ offset h s := by
  change max _ _ + _ * (0 : ℝ) ≤ max _ _ + _ * (s : ℝ)
  simpa using mul_nonneg (L_nonneg h) s.property.1

theorem H_trace_le_zero (p : S × unitInterval) (s : unitInterval) :
    H (trace p s) ≤ H (trace p 0) := by
  simp only [trace, advance_H]
  have hn : 0 ≤ H p.1 := p.1.val.1.property.1
  apply div_le_div_of_nonneg_left hn (by positivity)
  exact add_le_add_right (mul_le_mul_of_nonneg_right
      (show (offset p.2 0 : ℝ) ≤ (offset p.2 s : ℝ) from offset_zero_le p.2 s) hn) 1

theorem traces_same_height {p q : S × unitInterval} (hr : range (trace p) = range (trace q))
    (hh : p.2 = q.2) : H p.1 = H q.1 := by
  have bounds {p q : S × unitInterval} (h : range (trace p) ⊆ range (trace q)) :
      H (trace p 0) ≤ H (trace q 0) := by
    obtain ⟨s, hs⟩ := h (mem_range_self 0)
    rw [← hs]
    exact H_trace_le_zero q s
  have he := le_antisymm (bounds hr.le) (bounds hr.ge)
  simp only [trace, advance_H, hh] at he
  have hp : 0 ≤ H p.1 := p.1.val.1.property.1
  have hq : 0 ≤ H q.1 := q.1.val.1.property.1
  have hp' : 1 + (offset q.2 0 : ℝ) * H p.1 ≠ 0 := by positivity
  have hq' : 1 + (offset q.2 0 : ℝ) * H q.1 ≠ 0 := by positivity
  rw [div_eq_div_iff hp' hq'] at he
  linarith

theorem forward_fibers (p q : S × unitInterval) :
    forward p = forward q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0) := by
  constructor
  · intro he
    have hs := congrArg (fun K : SubcontinuaHyperspace S => K.val.val) he
    have hpr := congrArg (phaseProjection '' ·) hs
    rw [projected_forward, projected_forward] at hpr
    rcases (param_fibers _ _).mp (Subtype.ext (Subtype.ext hpr)) with hap|⟨hp, hq⟩
    · have hh : p.2 = q.2 := by
        apply Subtype.ext
        have e := congrArg (fun v : Params => (v.2 : ℝ)) hap
        change 1 - (p.2 : ℝ) = 1 - (q.2 : ℝ) at e
        linarith
      by_cases hz : p.2 = 0
      · exact .inr ⟨hz, hh ▸ hz⟩
      have hz' : q.2 ≠ 0 := hh ▸ hz
      simp only [forward, ite_eq_right hz, ite_eq_right hz'] at hs
      have hH := traces_same_height hs hh
      have hθ := turns.injective (congrArg Prod.fst hap)
      change θ p.1 + _ = θ q.1 + _ at hθ
      rw [hh] at hθ
      exact .inl (Prod.ext (coords_inj (Prod.ext hH (add_right_cancel hθ))) hh)
    · refine .inr ⟨Subtype.ext ?_, Subtype.ext ?_⟩
      · have e := congrArg ((↑) : unitInterval → ℝ) hp
        change 1 - (p.2 : ℝ) = 1 at e
        change (p.2 : ℝ) = 0
        linarith
      · have e := congrArg ((↑) : unitInterval → ℝ) hq
        change 1 - (q.2 : ℝ) = 1 at e
        change (q.2 : ℝ) = 0
        linarith
  · rintro (rfl|⟨hp, hq⟩)
    · rfl
    · simp [forward, hp, hq]

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.Winding
