/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingHp
public import TopologyByExample.Forcing.Logic.CohenJ
public import TopologyByExample.Forcing.Logic.ForcingRows

/-!
# A simultaneous negative answer to J and Hp

Countable choice for sets of reals fails in the symmetric Cohen
model. One forced negation rules out both principles, even before
any countable model or generic extension is extracted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


open MembershipModel MembershipModel.Topology AxiomSystem Internal

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

theorem ForcesTheory.not_hp (h : S.ForcesTheory p zermeloWithoutFoundation.theory)
    (hn : S.Forces p countableRealChoice.not) : S.Forces p Hp.formula.not :=
  (h.sound Hp.implies_realChoice).mt hn

theorem ForcesTheory.not_hp_of_not_choice (h : S.ForcesTheory p zf.theory)
    (hn : S.Forces p choiceFunctions.not) : S.Forces p Hp.formula.not :=
  (h.sound Hp.implies_choice).mt hn

theorem ForcesTheory.not_j_hp (h : S.ForcesTheory p zermeloWithoutFoundation.theory)
    (hn : S.Forces p countableRealChoice.not) :
    S.Forces p (Row.formula [.no .J, .no .Hp]) := by
  apply (forces_row _).mpr
  intro t ht
  simp only [List.mem_cons, List.not_mem_nil] at ht
  rcases ht with rfl | rfl | k
  · exact h.not_j hn
  · exact h.not_hp hn
  · exact k.elim

end NameModel

namespace BinaryCohen

theorem not_multiple (p : Condition) :
    system.model.Forces p MultipleChoice.formula.not :=
  ((system.closed.zermelo p).sound MultipleChoice.implies_realChoice).mt (not_realChoice p)

theorem not_hp (p : Condition) : system.model.Forces p Hp.formula.not :=
  (system.closed.zermelo p).not_hp (not_realChoice p)

theorem row (p : Condition) : system.model.Forces p (Row.formula [.no .J, .no .Hp]) :=
  (system.closed.zermelo p).not_j_hp (not_realChoice p)

end BinaryCohen

theorem CantorProfile.no_multiple {M : MembershipModel.{u}} (h : CantorProfile M false)
    (hm : M.Models zermeloWithoutFoundation.theory) : ¬ MultipleChoice M :=
  fun k => Bool.noConfusion (h.reals.mp
    ((M.holds_imp _ _).mp (hm.sound MultipleChoice.implies_realChoice)
      ((MultipleChoice.holds M).mpr k)))

theorem CantorProfile.no_hp {M : MembershipModel.{u}} (h : CantorProfile M false)
    (hm : M.Models zermeloWithoutFoundation.theory) : ¬ Hp M :=
  fun k => h.no_multiple hm ((MultipleChoice.holds M).mp
    ((M.holds_imp _ _).mp (hm.sound Hp.implies_multipleChoice) ((Hp.holds M).mpr k)))

/-- Keep the Cantor-space facts and both negative signs in the very same model. -/
theorem CantorProfile.negative_row (r : Bool) :
    ∃ M : MembershipModel.{0}, M.Enumerated ∧
      M.Models (Row.assuming [.no .J, .no .Hp] (regularity r)).theory ∧
      CantorProfile M false ∧ CantorFacts M ∧ ¬ MultipleChoice M := by
  obtain ⟨M, he, hm, h, hc, hj⟩ := J.countermodel r
  have hz := (regularity_implies_zermelo r).models hm
  refine ⟨M, he, (Row.models _ _ _).mpr ⟨hm, ?_⟩, h, hc, h.no_multiple hz⟩
  intro t ht
  simp only [List.mem_cons, List.not_mem_nil] at ht
  rcases ht with rfl | rfl | k
  · exact hj
  · exact h.no_hp hz
  · exact k.elim

end TopologyByExample.Forcing
