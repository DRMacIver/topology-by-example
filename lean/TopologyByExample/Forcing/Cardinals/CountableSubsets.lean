/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Countable subsets inside a model

The set of countable subsets of a set in the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of countable subsets of `P` in `M`. -/
def cntSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A => IsCountableIn M A) (TransitiveModel.powersetIn M P)

theorem mem_cntSubsetsIn {P A : ZFSet.{u}} (hPM : P ∈ M) :
    A ∈ cntSubsetsIn M P ↔ A ∈ M ∧ A ⊆ P ∧ IsCountableIn M A := by
  unfold cntSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hPM]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem cntSubsetsIn_mem {P : ZFSet.{u}} (hPM : P ∈ M) : cntSubsetsIn M P ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isCountableIn (TransitiveModel.powersetIn_mem hPM)

end TopologyByExample.Forcing
