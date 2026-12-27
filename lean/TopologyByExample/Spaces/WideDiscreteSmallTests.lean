/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteInvariants
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.TinyBundle004
public import TopologyByExample.Theorems.CpExtraDensity
public import TopologyByExample.Theorems.CpTargetProducts

/-!
# Small subspaces and points in uncountable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal Cardinals

variable {I X : Type} [TopologicalSpace X]

theorem ccc [SeparableSpace X] :
    ∀ S : Set (Set (I → X)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  ccc_pi_of_separable

theorem not_countablyTight [Uncountable I] [T1Space X] [Nontrivial X] :
    ¬CountablyTightSpace (I → X) :=
  PointwiseFunctionSpace.not_countablyTight_power

variable [Uncountable I] [T1Space X] [Nontrivial X] [SecondCountableTopology X]

theorem not_countableSpread : ¬CountableSpread (I → X) := by
  intro h
  exact (show ℵ₀ < #I from aleph0_lt_mk).ne
    ((spread_eq_aleph0_iff.mpr h).symm.trans (hereditary_eq I X).1)

theorem not_countablePiCharacter : ¬CountablePiCharacter (I → X) := by
  intro h
  exact (show ℵ₀ < #I from aleph0_lt_mk).ne
    ((piCharacter_eq_aleph0_iff.mpr h).symm.trans (local_eq I X).2.2.1)

theorem not_gdelta : ¬∀ x : I → X, IsGδ ({x} : Set (I → X)) := by
  intro h
  exact (show ℵ₀ < #I from aleph0_lt_mk).ne
    ((pseudocharacter_eq_aleph0_iff.mpr h).symm.trans (local_eq I X).2.2.2.1)

end TopologyByExample.WideDiscrete
