/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcedJ
public import TopologyByExample.Forcing.Logic.CantorProfiles

/-!
# Cohen countermodels to J with either status of Foundation

Failure of countable choice for sets of reals already suffices.
The countable countermodels have the same Cantor-space properties
on both sides of the change in Foundation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


open AxiomSystem MembershipModel MembershipModel.Topology

theorem BinaryCohen.not_j (p : BinaryCohen.Condition) :
    BinaryCohen.system.model.Forces p J.formula.not :=
  (BinaryCohen.system.closed.zermelo p).not_j (BinaryCohen.not_realChoice p)

theorem CantorProfile.not_j {M : MembershipModel.{u}} (h : CantorProfile M false)
    (hm : M.Models zermeloWithoutFoundation.theory) : ¬ J M :=
  fun hj => Bool.noConfusion (h.reals.mp
    ((M.holds_imp _ _).mp (hm.sound J.implies_realChoice) ((J.holds M).mpr hj)))

theorem MembershipModel.Topology.J.countermodel (r : Bool) :
    ∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models (regularity r).theory ∧
      CantorProfile M false ∧ CantorFacts M ∧ ¬ J M := by
  obtain ⟨M, he, hm, h⟩ := CantorProfile.cases_model r false
  have hz := (regularity_implies_zermelo r).models hm
  exact ⟨M, he, hm, h, (CantorFacts.holds M).mp (hz.sound CantorFacts.proof), h.not_j hz⟩

theorem MembershipModel.Topology.J.unprovable (r : Bool) :
    ¬ Provable (regularity r).theory J.formula := by
  obtain ⟨M, _, hm, _, _, k⟩ := J.countermodel r
  exact fun d => k ((J.holds M).mp (hm.sound d))

theorem MembershipModel.Topology.J.unprovable_zf : ¬ Provable zf.theory J.formula :=
  fun d => J.unprovable true (regularity_true_implies_zf.replay d)

end TopologyByExample.Forcing
