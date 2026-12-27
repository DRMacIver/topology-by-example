/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Squaring and even maps of the circle

A circle map homotopic to squaring has no even continuous square
root. Divide the homotopy by the squaring map and lift to a real
argument. Halving this argument gives a square root that takes
opposite values at some antipodal pair. Any other root must agree
with it up to a constant sign.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.GateRigid

/-- Squaring on the unit circle. -/
noncomputable def square : C(Circle, Circle) := ⟨fun z ↦ z ^ 2, continuous_id.pow 2⟩

private theorem antipodal_eq (f : C(Circle, ℝ)) : ∃ z, f z = f (-z) := by
  have hc : Continuous (fun z : Circle ↦ f (-z)) := f.continuous.comp continuous_neg
  rcases le_total (f 1) (f (-1)) with h | h
  · exact intermediate_value_univ₂ (a := 1) (b := -1) f.continuous hc h (by simpa using h)
  exact intermediate_value_univ₂ (a := -1) (b := 1) f.continuous hc (by simpa using h) h

private theorem exists_argument {a : C(Circle, Circle)} (h : square.Homotopic a) :
    ∃ L : C(Circle, ℝ), ∀ z, Circle.exp (L z) = a z / z ^ 2 := by
  obtain ⟨H⟩ := h
  let K : C(I × Circle, Circle) :=
    ⟨fun p ↦ H p / p.2 ^ 2, H.continuous.div' (continuous_snd.pow 2)⟩
  let c := ContinuousMap.const Circle (0 : ℝ)
  have h₀ (z : Circle) : K (0, z) = Circle.exp (c z) := by
    change H (0, z) / z ^ 2 = Circle.exp 0
    rw [H.apply_zero, Circle.exp_zero]
    exact div_self' _
  let M := Circle.isCoveringMap_exp.liftHomotopy K c h₀
  refine ⟨⟨fun z ↦ M (1, z), M.continuous.comp (continuous_const.prodMk continuous_id)⟩, ?_⟩
  intro z
  have e : Circle.exp (M (1, z)) = K (1, z) :=
    congrFun (Circle.isCoveringMap_exp.liftHomotopy_lifts K c h₀) (1, z)
  exact e.trans (by simp [K])

/-- Every circle map homotopic to squaring has a continuous square
root taking opposite values at some antipodal pair. -/
theorem exists_root_of_homotopic_square {a : C(Circle, Circle)} (h : square.Homotopic a) :
    ∃ r : C(Circle, Circle), (∀ z, r z ^ 2 = a z) ∧ ∃ z, r (-z) = -r z := by
  obtain ⟨L, hl⟩ := exists_argument h
  let r : C(Circle, Circle) :=
    ⟨fun z ↦ Circle.exp (L z / 2) * z,
      (Circle.exp.continuous.comp (L.continuous.div_const 2)).mul continuous_id⟩
  refine ⟨r, fun z ↦ ?_, ?_⟩
  · change (Circle.exp (L z / 2) * z) ^ 2 = _
    rw [mul_pow, sq, ← Circle.exp_add, add_halves, hl, div_mul_cancel]
  obtain ⟨z, hz⟩ := antipodal_eq L
  exact ⟨z, by simp [r, ← hz]⟩

/-- A continuous even complex-valued function cannot square to a
circle map homotopic to the squaring map. -/
theorem not_homotopic_even_square {a : C(Circle, Circle)} {g : C(Circle, ℂ)}
    (he : ∀ z, g (-z) = g z) (hs : ∀ z, (a z : ℂ) = g z ^ 2) : ¬ square.Homotopic a := by
  intro h
  obtain ⟨r, hr, z, hz⟩ := exists_root_of_homotopic_square h
  let f : Circle → ℂ := fun z ↦ r z
  have hf : Continuous f := continuous_subtypeVal.comp r.continuous
  have hsign (y) : f y = g y ∨ f y = -g y := by
    apply sq_eq_sq_iff_eq_or_eq_neg.mp
    exact (congrArg (fun w : Circle ↦ (w : ℂ)) (hr y)).trans (hs y)
  have hn : f (-z) = -f z := congrArg (fun w : Circle ↦ (w : ℂ)) hz
  obtain ⟨h₁, h₂⟩ : (∃ y, f y = g y) ∧ (∃ y, f y = -g y) := by
    rcases hsign z with ha | ha
    · exact ⟨⟨z, ha⟩, ⟨-z, by rw [hn, ha, he]⟩⟩
    exact ⟨⟨-z, by rw [hn, ha, neg_neg, he]⟩, ⟨z, ha⟩⟩
  obtain ⟨u, hu⟩ := h₁
  obtain ⟨v, hv⟩ := h₂
  obtain ⟨w, -, hw, hw'⟩ := isPreconnected_closed_iff.mp isPreconnected_univ _ _
    (isClosed_eq hf g.continuous) (isClosed_eq hf g.continuous.neg)
    (fun y _ ↦ hsign y) ⟨u, trivial, hu⟩ ⟨v, trivial, hv⟩
  have h₃ : f w = g w := hw
  have h₄ : f w = -g w := hw'
  exact Circle.coe_ne_zero (r w) (neg_eq_self.mp ((congrArg Neg.neg h₃).trans h₄.symm))

end TopologyByExample.GateRigid
