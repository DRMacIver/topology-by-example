/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HairyBall.Smooth
public import TopologyByExample.Theorems.Banach.HairyBall.Shell
public import TopologyByExample.Theorems.Banach.HairyBall.Determinant
public import TopologyByExample.Theorems.Banach.HairyBall.Odd
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# The hairy-ball theorem in every even sphere dimension

For a hypothetical nonvanishing tangent field, smooth and extend
it radially. Small displacements along it dilate a closed spherical
shell. Change of variables makes the resulting volume polynomial
in the displacement time. The exact scaling formula contradicts
this in odd ambient dimension.

The proof develops Milnor's argument in odd ambient dimension,
following the two-sphere case in `PolishSpacesSphereRP2` written by
Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric MeasureTheory Module
open scoped Pointwise

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E]

namespace HairyBall

variable [MeasurableSpace E] [BorelSpace E]

omit [FiniteDimensional ℝ E] [BorelSpace E] in
private theorem shell_measure_pos [Nontrivial E] (μ : Measure E) [Measure.IsAddHaarMeasure μ] :
    0 < μ (shell E 1 2) := by
  obtain ⟨x, hx⟩ := exists_norm_eq E (by norm_num : (0 : ℝ) ≤ 3 / 2)
  have ho : IsOpen {x : E | 1 < ‖x‖ ∧ ‖x‖ < 2} :=
    (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
  exact (ho.measure_pos μ ⟨x, by rw [mem_ofPred_eq, hx]; norm_num⟩).trans_le
    (measure_mono fun _ h ↦ ⟨h.1.le, h.2.le⟩)

/-- The volume of a displaced shell is polynomial near time zero,
whereas the exact volume scaling is a power of the Pythagorean factor. -/
theorem polynomial_volume (μ : Measure E) [Measure.IsAddHaarMeasure μ]
    {u : E → E} (hu : ∀ z ≠ 0, ContDiffAt ℝ 1 u z ∧
      inner ℝ (u z) z = 0 ∧ ‖u z‖ = ‖z‖) :
    ∃ p : Polynomial ℝ, ∀ᶠ t : ℝ in 𝓝 0,
      Real.sqrt (1 + t ^ 2) ^ finrank ℝ E * (μ (shell E 1 2)).toReal = p.eval t := by
  let A := shell E 1 2
  have ha : IsCompact A := compact_shell _ _
  have hn (x) (hx : x ∈ A) : x ≠ 0 := norm_pos_iff.mp (zero_lt_one.trans_le hx.1)
  have hf : ContinuousOn (fderiv ℝ u) A := fun x hx ↦
    ((hu x (hn x hx)).1.continuousAt_fderiv one_ne_zero).continuousWithinAt
  obtain ⟨p, hp⟩ := exists_polynomial_integral_abs_det hf ha μ
  refine ⟨p, ?_⟩
  filter_upwards [hp, eventually_shell_image hu] with t ht h
  let f (x : E) := x + t • u x
  have hd (x) (hx : x ∈ A) :
      HasFDerivWithinAt f (ContinuousLinearMap.id ℝ E + t • fderiv ℝ u x) A x :=
    HasFDerivAt.hasFDerivWithinAt ((hasFDerivAt_id x).add
      (((hu x (hn x hx)).1.differentiableAt one_ne_zero).hasFDerivAt.const_smul t))
  have he := integral_image_eq_integral_abs_det_fderiv_smul μ ha.measurableSet hd h.1
    (fun _ ↦ (1 : ℝ))
  have hv : f '' A = Real.sqrt (1 + t ^ 2) • A := h.2
  rw [hv, setIntegral_const, smul_eq_mul, mul_one, Measure.real_def,
    Measure.addHaar_smul_of_nonneg μ (Real.sqrt_nonneg _), ENNReal.toReal_mul,
    ENNReal.toReal_ofReal (by positivity)] at he
  simp only [smul_eq_mul, mul_one] at he
  exact he.trans ht

end HairyBall

/-- **Hairy-ball theorem.** Every continuous tangent field on the
unit sphere of an odd-dimensional real inner product space has a zero. -/
theorem hairy_ball (hd : Odd (finrank ℝ E)) (v : sphere (0 : E) 1 → E)
    (hv : Continuous v) (ht : ∀ x, inner ℝ (v x) x.val = 0) :
    ∃ x, v x = 0 := by
  by_contra! hn
  have : Nontrivial E := nontrivial_of_finrank_pos hd.pos
  let _ := borel E
  have : BorelSpace E := ⟨rfl⟩
  let μ : Measure E := Measure.addHaar
  obtain ⟨u, hu⟩ := HairyBall.homogeneous_field v hv ht hn
  obtain ⟨p, hp⟩ := HairyBall.polynomial_volume μ hu
  have hpos := ENNReal.toReal_pos (HairyBall.shell_measure_pos μ).ne'
    ((HairyBall.compact_shell 1 2).measure_lt_top (μ := μ)).ne
  exact HairyBall.not_polynomial_dilation hd hpos.ne' p hp

end TopologyByExample.Banach
