/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.MultipleChoiceLaw

/-!
# Recovering multiple choice from choice functions

An ordinary selector gives a single-element sample. This direction
only needs the elementary set operations and the natural numbers.
The two directions have different proof dependencies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem MultipleChoice.of_choice [M.Has .infinity] (hc : M.Holds choiceFunctions) :
    MultipleChoice M := by
  obtain ⟨w, hw⟩ := exists_naturals (M := M)
  exact ⟨w, hw, MultipleAt.of_choice hw (M.profile_choice.mpr hc)⟩

derive_law MultipleChoice.of_choice

theorem MultipleChoice.iff_choice [M.Has .foundation] [M.Has .replacement] [M.Has .infinity] :
    MultipleChoice M ↔ M.Holds choiceFunctions :=
  ⟨MultipleChoice.choice, MultipleChoice.of_choice⟩

derive_law MultipleChoice.iff_choice

open AxiomSystem

theorem MultipleChoice.from_choice :
    Provable zermeloWithoutFoundation.theory (choiceFunctions.imp MultipleChoice.formula) :=
  MultipleChoice.ofChoice.proof.over _

theorem MultipleChoice.equivalence :
    Provable zf.theory (MultipleChoice.formula.iff choiceFunctions) :=
  MultipleChoice.iffChoice.proof.over_zf

end Topology

end TopologyByExample.Forcing.MembershipModel
