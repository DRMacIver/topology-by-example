/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteThreshold
public import TopologyByExample.Spaces.WideDiscreteTransfer

/-!
# The bounding number and the first uncountable power

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal CardinalCharacteristics

variable {I X : Type} [TopologicalSpace X] [T0Space X] [Nontrivial X] [FirstCountableTopology X]

theorem first_alpha (k : Alpha.Kind) (h : #I = ℵ₁) (hb : boundingNumber ≠ ℵ₁) :
    Alpha.Space k (I → X) := by
  rw [alpha_iff k, h]
  exact lt_of_le_of_ne aleph_one_le_boundingNumber hb.symm

theorem at_first (k : Alpha.Kind) (h : #I = ℵ₁) :
    Alpha.Space k (I → X) ↔ boundingNumber ≠ ℵ₁ := by
  rw [alpha_iff k, h]
  exact ⟨fun h ↦ h.ne', fun h ↦ lt_of_le_of_ne aleph_one_le_boundingNumber h.symm⟩

omit [FirstCountableTopology X] in
theorem first_not_four (h : #I = ℵ₁) (hb : boundingNumber = ℵ₁) :
    ¬Alpha.Space .four (I → X) :=
  not_four (hb.trans h.symm).le

omit [FirstCountableTopology X] in
theorem wide_not_four (h : 𝔠 ≤ #I) : ¬Alpha.Space .four (I → X) :=
  not_four (boundingNumber_le_continuum.trans h)

end TopologyByExample.WideDiscrete
