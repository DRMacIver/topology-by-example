/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointApproximation
public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Tactic.FinCases

/-!
# Nonvanishing approximation on a parameter square

The square retracts from the boundary of the three-dimensional cube.
Thus approximation of vector fields on that boundary suffices for
avoiding a moving point at equal parameters in dimension three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tracks

local notation "V" => Fin 3 → ℝ

private theorem square_retract :
    ∃ j : C(I × I, sphere (0 : V) 1), ∃ r : C(sphere (0 : V) 1, I × I),
      ∀ p, r (j p) = p := by
  let v (p : I × I) : V := ![p.1.val, p.2.val, 1]
  have hv : Continuous v := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_subtypeVal.comp continuous_fst
    · exact continuous_subtypeVal.comp continuous_snd
    · exact continuous_const
  have hs (p : I × I) : v p ∈ sphere (0 : V) 1 := by
    apply mem_sphere_zero_iff_norm.mpr
    refine le_antisymm ((pi_norm_le_iff_of_nonneg zero_le_one).mpr ?_) ?_
    · intro i
      fin_cases i
      · exact (Real.norm_of_nonneg p.1.property.1).trans_le p.1.property.2
      · exact (Real.norm_of_nonneg p.2.property.1).trans_le p.2.property.2
      · exact norm_one.le
    exact (show ‖v p 2‖ = 1 from norm_one).symm.trans_le (norm_le_pi_norm _ _)
  let q : ℝ → I := projIcc 0 1 zero_le_one
  have hq : Continuous q := continuous_projIcc
  refine ⟨⟨fun p ↦ ⟨v p, hs p⟩, hv.subtype_mk _⟩,
    ⟨fun x ↦ (q (x.val 0), q (x.val 1)), ?_⟩, fun p ↦ ?_⟩
  · exact (hq.comp ((continuous_apply 0).comp continuous_subtypeVal)).prodMk
      (hq.comp ((continuous_apply 1).comp continuous_subtypeVal))
  exact Prod.ext (projIcc_val zero_le_one p.1) (projIcc_val zero_le_one p.2)

/-- Perturb a square of three-dimensional vectors to avoid zero everywhere. -/
theorem square_nonzero (f : C(I × I, V)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(I × I, V), (∀ p, g p ≠ 0) ∧ ∀ p, dist (g p) (f p) < ε := by
  obtain ⟨j, r, h⟩ := square_retract
  obtain ⟨g, hg, hd⟩ := exists_nonvanishing_approximation (f.comp r) hε
  refine ⟨g.comp j, fun p ↦ hg _, fun p ↦ ?_⟩
  simpa only [ContinuousMap.comp_apply, h] using hd (j p)

end TopologyByExample.FixedPointIndex.Tracks
