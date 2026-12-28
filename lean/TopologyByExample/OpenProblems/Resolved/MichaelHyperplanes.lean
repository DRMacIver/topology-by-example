/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Theorems.Banach.Dimension
public import TopologyByExample.Theorems.Banach.Hyperplane.Counterexample
public import TopologyByExample.Theorems.BanachCK.LocalClassification

/-!
# Michael's hyperplane selection problem under CH

An example in real c₀ indexed by the reals gives a conditional negative
answer to TBE-OP-0800 and its equivalent formulation TBE-OP-1058. The
result concerns a paracompact domain and an inseparable Banach target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace Cardinal
open scoped ZeroAtInfty

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelections

open Opit1GeneralContinuaAlgCp Banach Banach.Hyperplane

/-- Under CH there is a field of closed hyperplanes admitting no continuous
nowhere-zero selection. -/
theorem not_op0800_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ MichaelSelectionCodimensionOneNonzero := by
  intro hsel
  obtain ⟨X, _, _, _, L, hn, hl, hz⟩ := counterexample_of_ch h
  have hi : ¬ FiniteDimensional ℝ C₀(Label, ℝ) := by
    rw [BanachCK.C0.finiteDimensional_zeroAtInfty_real_iff, not_finite_iff_infinite]
    infer_instance
  have he (x : X) : L x ≠ 0 := norm_pos_iff.mp ((hn x).symm ▸ zero_lt_one)
  obtain ⟨f, hf, hv⟩ := hsel X _ inferInstance inferInstance inferInstance
    (infiniteDimensional_iff_outside_finset.mp hi) (fun x ↦ {v | L x v = 0})
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hl) fun x ↦ ⟨L x, he x, rfl⟩
  obtain ⟨x, hx⟩ := hz f hf fun x ↦ (hv x).1
  exact (hv x).2 hx

/-- The same counterexample applies to the later formulation. -/
theorem not_op1058_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ QagtPartQ2.GutevMichaelCodimensionOneZeroAvoidingSelection :=
  not_op0800_of_ch h

end TopologyByExample.OpenProblems.Solutions.MichaelSelections
