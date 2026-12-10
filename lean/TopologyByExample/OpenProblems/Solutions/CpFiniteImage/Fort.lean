/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpFiniteImage.FiniteCoordinates
public import TopologyByExample.Theorems.CompactHausdorffExamples

/-!
# A σ-compact image of functions on the one-point compactification

Subtract the value at infinity, then discard values at most one and clip the remainder to
the unit interval. Continuity at infinity makes the resulting support finite. Conversely,
any finite list of prescribed coordinates is attained by a continuous finite perturbation.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function _root_.OnePoint

namespace TopologyByExample.OpenProblems.Solutions.FiniteCoordinates

variable (D : Type) [TopologicalSpace D] [DiscreteTopology D]

/-- There is a continuous surjection from functions on `A(D)` to the finite-support cube. -/
theorem fort_surjection : ∃ φ : CpSpace (_root_.OnePoint D) → Y D, Continuous φ ∧ Surjective φ := by
  classical
  let jump (f : CpSpace (_root_.OnePoint D)) (d : D) := f.val d - f.val ∞
  have hfin (f : CpSpace (_root_.OnePoint D)) : {d | clip (jump f d) ≠ 0}.Finite := by
    have ht := (continuous_iff_from_discrete f.val).mp f.property
    have he := eventually_cofinite.mp (Metric.tendsto_nhds.mp ht 1 zero_lt_one)
    refine he.subset fun d hd hsmall ↦ hd (clip_zero ?_)
    exact (le_abs_self _).trans (le_of_lt (by simpa [Real.dist_eq] using hsmall))
  let φ (f : CpSpace (_root_.OnePoint D)) : Y D := ⟨fun d ↦ clip (jump f d), hfin f⟩
  have ev (d : _root_.OnePoint D) : Continuous fun f : CpSpace (_root_.OnePoint D) ↦ f.val d :=
    (continuous_apply d).comp continuous_subtypeVal
  refine ⟨φ, (continuous_pi fun d : D ↦ continuous_clip.comp
    ((ev (d : _root_.OnePoint D)).sub (ev ∞))).subtype_mk _, ?_⟩
  intro y
  let v (d : D) : ℝ := if y.val d = 0 then 0 else (y.val d : ℝ) + 1
  have hv : Tendsto v cofinite (𝓝 0) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [y.property.eventually_cofinite_notMem] with d hd
    simp [v, show y.val d = 0 from not_not.mp hd]
  let g := continuousMapMkDiscrete v 0 hv
  refine ⟨⟨g, g.continuous⟩, Subtype.ext (funext fun d ↦ ?_)⟩
  change clip (v d - 0) = y.val d
  by_cases hy : y.val d = 0
  · simp [v, hy, clip_zero (by norm_num : (0:ℝ) ≤ 1)]
  · simpa [v, hy] using clip_shift (y.val d)

private abbrev D₀ := WithDiscreteTopology ℝ
private instance : Uncountable D₀ := (WithTopology.equiv ℝ ⊥).uncountable_iff.mpr inferInstance

/-- Tkachuk's Eberlein domain question has a negative answer. -/
theorem not_eberlein : ¬ TkachukCpVol4.EberleinCpSigmaCompactImageCosmic := by
  obtain ⟨φ, hc, hs⟩ := fort_surjection D₀
  intro h
  exact no_network D₀ (h (_root_.OnePoint D₀) (Y D₀) inferInstance
    CompactHausdorff.fort_eberleinCompact inferInstance (sigmaCompact D₀) ⟨φ, hc, hs⟩).2.2

/-- The same space is Corson compact. -/
theorem not_corson : ¬ TkachukCpVol4.CorsonCpSigmaCompactImageCosmic := by
  obtain ⟨φ, hc, hs⟩ := fort_surjection D₀
  have : EberleinCompactSpace (_root_.OnePoint D₀) := CompactHausdorff.fort_eberleinCompact
  intro h
  exact no_network D₀ (h (_root_.OnePoint D₀) (Y D₀) inferInstance
    CompactHausdorff.eberleinCompact_corsonCompact inferInstance (sigmaCompact D₀) ⟨φ, hc, hs⟩).2.2

end TopologyByExample.OpenProblems.Solutions.FiniteCoordinates
