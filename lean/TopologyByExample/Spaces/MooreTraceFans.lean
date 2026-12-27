/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceStandard
public import TopologyByExample.Spaces.TransversalFanWeight
public import TopologyByExample.Spaces.TransversalFanDiscrete
public import TopologyByExample.Spaces.TransversalFanLocals
public import TopologyByExample.Spaces.TransversalFanDevelopment
public import TopologyByExample.Spaces.SplitSequenceExamples

/-!
# Two separable Moore extensions under CH

The all-countable transversal fan and the split sequence fan with Cantor
fibres give different remainders at the continuum. Under CH each acquires
a countably infinite dense discrete complement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace Cardinals

theorem weight_ch {X : Type} [TopologicalSpace X] (hw : WeightAtMostContinuum X)
    (h : continuum.{0} = ℵ₁) : weight X ≤ ℵ₁ :=
  ((weight_le_iff aleph0_le_continuum).mpr hw.out).trans_eq h

/-- All countable transversals on the real alphabet. -/
abbrev Transversal := (TransversalFans.Data.allCountable ℝ).Space

/-- The Cantor-fibre split sequence fan over real rows. -/
abbrev Split := SplitSequences.Data.compactReal.Space

theorem transversal_inhabited : Nonempty Transversal :=
  ⟨TransversalFans.Data.Space.tip (fun _ ↦ 0)⟩

theorem split_inhabited : Nonempty Split := ⟨SplitSequences.Data.Space.tip 0⟩

/-- Integer extension of the all-countable transversal fan. -/
def transversalExtension (h : continuum.{0} = ℵ₁) : Data Transversal := by
  have := transversal_inhabited
  exact standard (weight_ch TransversalFans.Data.allCountable_weight h)

/-- Integer extension of the split sequence fan with Cantor fibres. -/
def splitExtension (h : continuum.{0} = ℵ₁) : Data Split := by
  have := split_inhabited
  exact standard (weight_ch (SplitSequences.Data.cantor_weight mk_real.le) h)

theorem transversal_size : #Transversal = 𝔠 :=
  (TransversalFans.Data.allCountable_short ℝ).size mk_real.le

theorem split_size : #Split = 𝔠 :=
  SplitSequences.Data.compactReal.exact_size mk_real SplitSequences.Data.bits_size.le

theorem split_moore : Develop.Moore Split := by
  have := SplitSequences.Data.bits_developable
  exact SplitSequences.Data.compactReal.moore

theorem transversal_not_local : ¬ WeaklyLocallyCompactSpace Transversal :=
  (TransversalFans.Data.allCountable_full ℝ).not_weaklyLocallyCompact

end TopologyByExample.MooreTraces
