/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteSizes
public import TopologyByExample.Spaces.WideDiscreteConsequences
public import TopologyByExample.Spaces.WideDiscreteHigher
public import TopologyByExample.Spaces.WideDiscreteCompact
public import TopologyByExample.Spaces.WideDiscreteClosedPower
public import TopologyByExample.Spaces.WideDiscreteProducts
public import TopologyByExample.Spaces.WideDiscreteAlphabets
public import TopologyByExample.Spaces.WideDiscreteZero
public import TopologyByExample.Operators.CountablePower

/-!
# Consequences for uncountable noncompact powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal

variable {I X : Type} [TopologicalSpace X]

/-- A fixed index set of cardinality two to the continuum. -/
def Super := Set ℝ

theorem mk_super : #Super = 2 ^ 𝔠 := by rw [Super, mk_set, mk_real]

instance : Uncountable Super :=
  aleph0_lt_mk_iff.mp (aleph0_le_continuum.trans_lt ((cantor _).trans_eq mk_super.symm))

theorem uncountable_interval_sets : Uncountable (Set unitInterval) := by
  apply aleph0_lt_mk_iff.mp
  rw [mk_set, mk_unitInterval]
  exact aleph0_le_continuum.trans_lt (cantor _)

theorem super_wide (hi : #I = 2 ^ 𝔠) : 𝔠 < #I :=
  (cantor 𝔠).trans_eq hi.symm

theorem noncompact [NoncompactSpace X] : ¬CompactSpace X :=
  not_compactSpace_iff.mpr inferInstance

theorem no_kernel [T1Space X] [NoncompactSpace X] (hi : 𝔠 ≤ #I) :
    ¬VanDouwenDSpace (I → X) :=
  fun h ↦ noncompact ((d_iff_compact hi).mp h)

theorem ch_no_kernel [T1Space X] [NoncompactSpace X] [Uncountable I]
    (ch : Cardinal.continuum.{0} = ℵ₁) : ¬VanDouwenDSpace (I → X) :=
  no_kernel (ch.trans_le (aleph_one_le_iff.mpr aleph0_lt_mk))

theorem rational_zero : ZeroDimensionalSpace ℚ := inferInstance

theorem discrete : Standard ℕ := Or.inl ⟨Homeomorph.refl _⟩

theorem rational : Standard ℚ := Or.inr (Or.inl ⟨Homeomorph.refl _⟩)

theorem real : Standard ℝ := Or.inr (Or.inr ⟨Homeomorph.refl _⟩)

end TopologyByExample.WideDiscrete
