/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullPermutationActions
public import TopologyByExample.Theorems.ContinuumPowerCDH
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.TinyBundle062

/-!
# Symmetry and dense subsets in powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal FullPermutationActions

variable {I X : Type} [TopologicalSpace X] [Nontrivial X]

theorem not_cdh [T1Space X] [SeparableSpace X] (hi : #I = 𝔠) :
    ¬CountableDenseHomogeneousSpace (I → X) := by
  obtain ⟨e⟩ := Cardinal.eq.mp (hi.trans mk_unitInterval.symm)
  have h : (I → X) ≃ₜ (unitInterval → X) := Homeomorph.piCongrLeft (Y := fun _ ↦ X) e
  exact fun hc ↦ ContinuumPower.not_cdh ((Homeomorph.countableDenseHomogeneousSpace_iff h).mp hc)

variable [Infinite I]

theorem uncountable_group : ¬CountableHomeomorphismGroup (I → X) :=
  not_countable power

theorem noncommutative : ¬AbelianHomeomorphismGroup (I → X) :=
  not_abelian power

theorem shift : ¬TorsionHomeomorphismGroup (I → X) :=
  not_torsion power

end TopologyByExample.WideDiscrete
