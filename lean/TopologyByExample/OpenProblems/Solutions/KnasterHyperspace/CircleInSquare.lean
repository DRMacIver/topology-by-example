/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.Mixed
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# The limiting circle inside the square

The sine and cosine coordinates give a closed embedding of the additive circle into the square
at height zero.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function Complex
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
noncomputable section

/-- The affine rescaling of a real number in `[-1,1]` to the unit interval. -/
def mid (x : ℝ) (h : |x| ≤ 1) : unitInterval :=
  ⟨(x + 1) / 2, by constructor <;> linarith [(abs_le.mp h).1, (abs_le.mp h).2]⟩

/-- The circle inscribed in the unit square, parametrized by turns. The two coordinates are
rescaled real and imaginary parts. -/
def circSq (u : UnitAddCircle) (i : Fin 2) : unitInterval :=
  let z := (AddCircle.toCircle u : ℂ)
  if i = 0 then mid z.re (by simpa [z] using Complex.abs_re_le_norm z)
  else mid z.im (by simpa [z] using Complex.abs_im_le_norm z)

lemma continuous_circSq : Continuous circSq := by
  have hz : Continuous (fun u : UnitAddCircle => (AddCircle.toCircle u : ℂ)) :=
    continuous_subtypeVal.comp AddCircle.continuous_toCircle
  apply continuous_pi
  intro i
  by_cases hi : i = 0 <;> simp only [circSq, hi, ite_true, ite_false] <;>
    apply Continuous.subtype_mk <;> fun_prop

lemma circSq_injective : Injective circSq := by
  intro u v huv
  apply AddCircle.injective_toCircle one_ne_zero
  apply Circle.ext
  apply Complex.ext
  · have h := congrArg (fun s : Sq => (s 0 : ℝ)) huv
    simp [circSq, mid] at h
    linarith
  · have h := congrArg (fun s : Sq => (s 1 : ℝ)) huv
    simp [circSq, mid] at h
    linarith

/-- A real angle in radians as an element of the additive circle of period one. -/
def turn (s : ℝ) : UnitAddCircle := ((s / (2 * Real.pi) : ℝ) : UnitAddCircle)

lemma continuous_turn : Continuous turn :=
  (AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_id.div_const _)

lemma circSq_turn (s : ℝ) : circSq (turn s) = circ s := by
  have ha : 2 * Real.pi / 1 * (s / (2 * Real.pi)) = s := by field_simp
  have he : AddCircle.toCircle (turn s) = Circle.exp s := by
    rw [turn, AddCircle.toCircle_apply_mk, ha]
  funext i
  apply Subtype.ext
  by_cases hi : i = 0 <;>
    simp [circSq, he, Circle.coe_exp, Complex.exp_re, Complex.exp_im, circ, hi, mid]

/-! ### The limit circle in the continuum -/

/-- The inclusion of the circle of limiting phases into the height-zero square. -/
def circX (u : UnitAddCircle) : X := base (circSq u)

lemma closedEmbedding_circX : IsClosedEmbedding circX :=
  (continuous_base.comp continuous_circSq).isClosedEmbedding (by
    intro u v h
    exact circSq_injective (congrArg (fun x : X => x.val.2) h))

lemma range_circX : range circX = limitCircle := by
  ext x
  constructor
  · rintro ⟨u, rfl⟩
    induction u using QuotientAddGroup.induction_on with | _ u =>
    refine ⟨2 * Real.pi * u, ?_⟩
    rw [Function.comp_apply, ← circSq_turn]
    change base (circSq (((2 * Real.pi * u / (2 * Real.pi)) : ℝ) : UnitAddCircle)) = _
    rw [mul_div_cancel_left₀ _ (by positivity)]
    rfl
  · rintro ⟨s, rfl⟩
    exact ⟨turn s, congrArg base (circSq_turn s)⟩

lemma closed_limitCircle : IsClosed limitCircle :=
  range_circX ▸ closedEmbedding_circX.isClosed_range

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
