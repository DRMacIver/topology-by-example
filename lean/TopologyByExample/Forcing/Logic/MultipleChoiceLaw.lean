/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ChoiceWithin
public import TopologyByExample.Forcing.Logic.TransitiveHulls
public import TopologyByExample.Forcing.Logic.ExpandedZF

/-!
# From multiple choice to Choice in arbitrary models of ZF

For a particular family, it suffices to have a transitive well-founded
set containing the union. Foundation supplies well-foundedness.
Replacement supplies the transitive hull. This separates the use of
both assumptions from the topology of the fan.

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

/-- Full Choice from local choices once every set has a well-founded transitive hull. -/
theorem MultipleChoice.choice_of_hulls [M.Has .foundation] (h : MultipleChoice M)
    (ht : M.TransitiveHulls) : M.Holds choiceFunctions := by
  obtain ⟨w, hw, h⟩ := h
  apply M.profile_choice.mp
  apply choice_of_selects
  intro A hn
  obtain ⟨T, hs, ht⟩ := ht (M.sUnion A)
  apply h.selectsIn hw ht (wellFoundedOn_of_foundation T) A _ hn
  exact fun E he x hx => hs _ (mem_sUnion.mpr ⟨E, he, hx⟩)

theorem MultipleChoice.choice [M.Has .foundation] [M.Has .replacement]
    (h : MultipleChoice M) : M.Holds choiceFunctions := by
  obtain ⟨w, hw, k⟩ := h
  exact MultipleChoice.choice_of_hulls ⟨w, hw, k⟩ hw.transitiveHulls

theorem Hp.choice [M.Has .foundation] [M.Has .replacement] (h : Hp M) :
    M.Holds choiceFunctions := h.multipleChoice.choice

derive_law MultipleChoice.choice_of_hulls
derive_law MultipleChoice.choice
derive_law Hp.choice

open AxiomSystem

theorem MultipleChoice.implies_choice :
    Provable zf.theory (MultipleChoice.formula.imp choiceFunctions) :=
  MultipleChoice.choice.proof.over_zf

theorem Hp.implies_choice :
    Provable zf.theory (Hp.formula.imp choiceFunctions) :=
  Hp.choice.proof.over_zf

end Topology

end TopologyByExample.Forcing.MembershipModel
