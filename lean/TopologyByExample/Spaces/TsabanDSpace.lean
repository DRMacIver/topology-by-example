/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Spaces.TsabanDSpace.Construction
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ClopenTranslationSwap

/-!
# Tsaban's space: a hereditarily Lindelöf non-D-space under CH

Under the Continuum Hypothesis, `TopologyByExample.TsabanSpace` is the subspace of the Cantor
cube `2^{ω₁}` built by the transfinite construction of `TopologyByExample.Tsaban.ConstructionData`
(Boaz Tsaban, *A consistent solution of the D-space Problem*, arXiv:2609.08039, 2026), for a
fixed choice of the construction data. It is zero-dimensional and Hausdorff (as is every subspace
of the Cantor cube), hereditarily Lindelöf, and not a D-space in van Douwen's sense. When CH fails
the definition defaults to the empty subspace.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it. It was factored out of a solution file by
Claude (Anthropic's AI model) under the same direction.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample

open Tsaban

open Classical in
/-- Tsaban's subset of the Cantor cube `2^{ω₁}`: under CH, the range `X` of the transfinite
construction for a chosen `Tsaban.ConstructionData`; the empty set when CH fails. -/
def tsabanSet : Set Tsaban.Cantor :=
  if h : Cardinal.continuum.{0} = ℵ₁ then (exists_constructionData_of_ch h).some.X else ∅

/-- Tsaban's space, the subspace `tsabanSet` of the Cantor cube `2^{ω₁}`. -/
abbrev TsabanSpace : Type := tsabanSet

namespace TsabanSpace

/-- Under CH, `tsabanSet` is the range of the construction for the chosen data. -/
theorem tsabanSet_eq_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    tsabanSet = (exists_constructionData_of_ch hCH).some.X := by
  rw [tsabanSet, dite_eq_left hCH]

/-- Tsaban's space is zero-dimensional, being a subspace of the Cantor cube. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace TsabanSpace :=
  haveI : ZeroDimensionalSpace Tsaban.Cantor :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- Under CH, Tsaban's space is nonempty. -/
theorem nonempty (hCH : Cardinal.continuum.{0} = ℵ₁) : Nonempty TsabanSpace := by
  change Nonempty (tsabanSet : Set Tsaban.Cantor)
  rw [tsabanSet_eq_of_ch hCH]
  exact ⟨⟨_, mem_range_self (⊥ : Ω)⟩⟩

/-- Under CH, Tsaban's space is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace (hCH : Cardinal.continuum.{0} = ℵ₁) :
    HereditarilyLindelofSpace TsabanSpace := by
  change HereditarilyLindelofSpace (tsabanSet : Set Tsaban.Cantor)
  rw [tsabanSet_eq_of_ch hCH]
  exact ConstructionData.hereditarilyLindelof_X _

/-- Under CH, Tsaban's space is not a D-space in van Douwen's sense. -/
theorem not_vanDouwenDSpace (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ VanDouwenDSpace TsabanSpace := by
  change ¬ VanDouwenDSpace (tsabanSet : Set Tsaban.Cantor)
  rw [tsabanSet_eq_of_ch hCH]
  exact ConstructionData.not_vanDouwenDSpace_X _

example : T2Space TsabanSpace := inferInstance
example : RegularSpace TsabanSpace := inferInstance

end TsabanSpace

end TopologyByExample
