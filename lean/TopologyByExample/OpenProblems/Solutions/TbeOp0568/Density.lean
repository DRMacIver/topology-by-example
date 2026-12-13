/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Null
public import Mathlib.MeasureTheory.Measure.Decomposition.IntegralRNDeriv
public import Mathlib.MeasureTheory.Measure.Decomposition.RadonNikodym
public import Mathlib.MeasureTheory.Measure.SeparableMeasure

/-!
# Separable families of probabilities dominated by one reference measure

The variation of the cylinder weights is bounded by the L¹ distance
between the Radon–Nikodym derivatives of the corresponding probabilities.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory
open scoped ENNReal

/-- The level-k partition covers Cantor space. -/
theorem level_cover (k : ℕ) : (⋃ s : Fin k → Bool, cell (List.ofFn s)) = univ := by
  apply eq_univ_of_forall
  intro x
  refine mem_iUnion.mpr ⟨fun i => x i.val, ?_⟩
  exact mem_cell.mpr (by rw [List.length_ofFn]; rfl)

/-- Distinct words on a common level have disjoint cylinders. -/
theorem level_disjoint (k : ℕ) :
    Pairwise (Disjoint on fun s : Fin k → Bool => cell (List.ofFn s)) := by
  intro s t hst
  refine disjoint_left.mpr fun x hx hy => hst (List.ofFn_injective ?_)
  have hs := mem_cell.mp hx
  have ht := mem_cell.mp hy
  rw [List.length_ofFn] at hs ht
  exact hs.symm.trans ht

variable (μ : CantorProbMeasure)

private def density (ν : CantorProbMeasure) : Lp ℝ 1 (coded μ) :=
  Integrable.toL1 (fun x => ((coded ν).rnDeriv (coded μ) x).toReal)
    Measure.integrable_toReal_rnDeriv

private theorem integral_density (ν : CantorProbMeasure) (h : coded ν ≪ coded μ)
    (s : List Bool) : ∫ x in cell s, density μ ν x ∂coded μ = ν.val s := by
  have he := Measure.setIntegral_toReal_rnDeriv h (cell s)
  rw [measureReal_def, coded_cell, ENNReal.toReal_ofReal (ν.property.1 _)] at he
  refine Eq.trans (integral_congr_ae (ae_restrict_of_ae ?_)) he
  exact Integrable.coeFn_toL1 _

private theorem tv_le_dist (ν ξ : CantorProbMeasure) (hn : coded ν ≪ coded μ)
    (hx : coded ξ ≪ coded μ) :
    tv ν ξ ≤ dist (density μ ν) (density μ ξ) := by
  refine ciSup_le fun k => ?_
  let f := density μ ν - density μ ξ
  have hf := (L1.integrable_coeFn f).norm
  rw [dist_eq_norm, L1.norm_eq_integral_norm]
  change tvk k ν ξ ≤ ∫ x, ‖f x‖ ∂coded μ
  rw [← setIntegral_univ, ← level_cover k, integral_iUnion_fintype
    (fun _ => cell_measurable _) (level_disjoint k) (fun _ => hf.integrableOn)]
  refine Finset.sum_le_sum fun s _ => ?_
  rw [← integral_density μ ν hn, ← integral_density μ ξ hx, ← integral_sub
    (L1.integrable_coeFn _).integrableOn (L1.integrable_coeFn _).integrableOn]
  have he := Lp.coeFn_sub (density μ ν) (density μ ξ)
  rw [← Real.norm_eq_abs]
  erw [← integral_congr_ae (ae_restrict_of_ae he)]
  exact norm_integral_le_integral_norm _

/-- Each equivalence class of measures is separable for variation. -/
theorem tv_dense :
    ∃ f : ℕ → CantorProbMeasure, ∀ ν, EquivMeasure μ ν →
      ∀ ε : ℝ, 0 < ε → ∃ n, tv ν (f n) < ε := by
  let A := {ν : CantorProbMeasure // coded ν ≪ coded μ}
  have : Nonempty A := ⟨μ, Measure.AbsolutelyContinuous.rfl⟩
  let d : A → Lp ℝ 1 (coded μ) := fun ν => density μ ν.val
  let S := range d
  have : Fact ((1 : ℝ≥0∞) ≠ ∞) := ⟨ENNReal.one_ne_top⟩
  choose a ha using fun n => (denseSeq S n).property
  refine ⟨fun n => (a n).val, fun ν h ε hε => ?_⟩
  have hν := ((equivMeasure_iff μ ν).mp h).2
  let b : A := ⟨ν, hν⟩
  obtain ⟨n, hn⟩ := (denseRange_denseSeq S).exists_dist_lt ⟨d b, mem_range_self b⟩ hε
  refine ⟨n, (tv_le_dist μ ν (a n).val hν (a n).property).trans_lt ?_⟩
  change dist (d b) (d (a n)) < ε
  rw [ha n]
  exact hn

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
