/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.AxiomSigns
public import TopologyByExample.Forcing.Logic.ChoiceStatements
public import TopologyByExample.Forcing.Logic.CountableUnions

/-!
# Keeping the choice principles of a transitive model

Start from any transitive model of ZF. Choose either sign of
Foundation. The resulting membership model has that sign, satisfies
Collection and agrees with the starting model on the countable-union
principle and four versions of Choice in the same structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- A choice profile shared by a transitive model and a possibly
ill-founded first-order structure. -/
structure MembershipModel.SameChoice (N : MembershipModel.{u + 1})
    (M : Set ZFSet.{u}) [TransitiveZF M] : Prop where
  choice : N.Holds choiceFunctions ↔ ChoiceIn M
  dc : N.Holds dependentChoice ↔ DependentChoiceIn M
  cc : N.Holds countableChoice ↔ CountableChoiceIn M
  unions : N.Holds countableUnions ↔ CountableUnionsIn M
  reals : N.Holds countableRealChoice ↔ RealChoiceIn M

theorem MembershipModel.Agrees.sameChoice {N : MembershipModel.{u + 1}}
    (h : N.Agrees (MembershipModel.ofClass M TransitiveZF.nonempty)) : N.SameChoice M :=
  ⟨h.choice.trans ((ChoiceFunctionsIn.statement.holds_ofClass M).trans
    choiceFunctions_iff_choice), h.dc.trans (DependentChoiceIn.statement.holds_ofClass M),
    h.cc.trans (CountableChoiceIn.statement.holds_ofClass M),
    h.unions.trans (CountableUnionsIn.statement.holds_ofClass M),
    h.reals.trans (RealChoiceIn.statement.holds_ofClass M)⟩

theorem TransitiveZF.with_regularity (M : Set ZFSet.{u}) [TransitiveZF M] (b : Bool) :
    ∃ N : MembershipModel.{u + 1}, N.Models (AxiomSystem.regularity b).theory ∧ N.SameChoice M := by
  obtain ⟨N, hn, h⟩ := (TransitiveZF.models M).regularity b
  exact ⟨N, hn, h.sameChoice⟩

/-- This theory leaves Foundation open, fixes DC, and either asserts
choice functions or rules them out. -/
def AxiomSystem.dcAndChoice (b : Bool) : AxiomSystem :=
  (withCollection.add .dependentChoice).deciding choiceFunctions rfl b

theorem MembershipModel.models_dcAndChoice (N : MembershipModel.{u}) (b : Bool) :
    N.Models (AxiomSystem.dcAndChoice b).theory ↔
      N.Models AxiomSystem.withCollection.theory ∧ N.Holds dependentChoice ∧
        (N.Holds choiceFunctions ↔ b = true) := by
  refine (N.models_deciding (.add .withCollection .dependentChoice)
    (φ := choiceFunctions) rfl b).trans ?_
  rw [N.models_add, N.profile_dependentChoice, and_assoc]

/-- Foundation is undecidable even after fixing the choice profile to this extent. -/
theorem independent_foundation_of_dc_choice (b : Bool)
    (hd : DependentChoiceIn M) (hc : ChoiceIn M ↔ b = true) :
    (AxiomSystem.dcAndChoice b).Independent zfcFoundation := by
  have H (r) : ∃ N : MembershipModel.{u + 1}, N.Models (AxiomSystem.dcAndChoice b).theory ∧
      (N.Holds zfcFoundation ↔ r = true) := by
    obtain ⟨N, hn, hp⟩ := TransitiveZF.with_regularity M r
    obtain ⟨h, hr⟩ := (N.models_regularity _).mp hn
    exact ⟨N, (N.models_dcAndChoice _).mpr ⟨h, hp.dc.mpr hd, hp.choice.trans hc⟩, hr⟩
  obtain ⟨A, ha, he⟩ := H true
  obtain ⟨B, hb, hf⟩ := H false
  exact AxiomSystem.independent_of_models ha (he.mpr rfl) hb (fun h ↦ Bool.noConfusion (hf.mp h))

end TopologyByExample.Forcing
