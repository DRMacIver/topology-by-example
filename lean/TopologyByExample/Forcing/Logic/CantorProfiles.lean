/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CountableModel
public import TopologyByExample.Forcing.Logic.InvariantCantor
public import TopologyByExample.Forcing.Logic.CohenSequential

/-!
# Two Cantor profiles with either state of Foundation

The two models separate three properties of Cantor space
from sequential compactness. After choosing a model, both
signs of Foundation are available while its complete row of
fourteen answers stays fixed. Choice means existence of choice
functions, also in the nonregular models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


open MembershipModel MembershipModel.Topology AxiomSystem

/-- A pair of profiles, each attainable with or without Foundation. -/
structure CantorProfile (M : MembershipModel.{u}) (positive : Bool) : Prop where
  /-- Choice functions for arbitrary families of nonempty sets. -/
  choice : M.Holds choiceFunctions ↔ positive
  /-- Dependent choice. -/
  dependent : M.Holds dependentChoice ↔ positive
  /-- Countable choice. -/
  countable : M.Holds countableChoice ↔ positive
  /-- Countable choice for sets of reals. -/
  reals : M.Holds countableRealChoice ↔ positive
  /-- In both profiles every sequence has a convergent subsequence. -/
  seqCompact : CantorSeqCompact M
  /-- Sequentiality distinguishes the two examples. -/
  sequential : CantorSequential M ↔ positive
  /-- Countable tightness distinguishes the two examples. -/
  tight : CantorTight M ↔ positive
  /-- The Fréchet–Urysohn property distinguishes the two examples. -/
  frechet : CantorFrechet M ↔ positive

namespace CantorProfile

variable {M : MembershipModel.{u}} {b : Bool}

/-- These implications suffice to pin down the profile. -/
theorem of_signs (hm : M.Models zermeloWithoutFoundation.theory)
    (hc : b → M.Holds choiceFunctions) (hn : M.Holds CantorSequential.formula → b) :
    CantorProfile M b := by
  have d := (M.holds_imp _ _).mp (hm.sound dependent_of_choice)
  have c := (M.holds_imp _ _).mp (hm.sound countable_of_dependent)
  have r := (M.holds_imp _ _).mp (hm.sound reals_of_countable)
  have s := (M.holds_imp _ _).mp (hm.sound CantorSequential.of_choice)
  have he : M.Holds countableRealChoice ↔ b :=
    ⟨fun h => hn (s h), fun h => r (c (d (hc h)))⟩
  exact ⟨⟨fun h => he.mp (r (c (d h))), hc⟩, ⟨fun h => he.mp (r (c h)), fun h => d (hc h)⟩,
    ⟨fun h => he.mp (r h), fun h => c (d (hc h))⟩, he,
    (CantorSeqCompact.holds _).mp (hm.sound CantorSeqCompact.proof),
    (CantorSequential.holds _).symm.trans ⟨hn, fun h => s (he.mpr h)⟩,
    (CantorTight.holds _).symm.trans ((CantorTight.equivalence.models_iff hm).trans he),
    (CantorFrechet.holds _).symm.trans ((CantorFrechet.equivalence.models_iff hm).trans he)⟩

theorem zf_model (b : Bool) : ∃ M : MembershipModel.{0}, M.Enumerated ∧
    M.Models zf.theory ∧ CantorProfile M b := by
  cases b
  · obtain ⟨N, he, hn, _, hs, _⟩ := BinaryCohen.witness
    exact ⟨N, he, hn, of_signs (zf_implies_zermelo.models hn)
      (fun k => Bool.noConfusion k) (fun h => (hs h).elim)⟩
  obtain ⟨N, he, h⟩ := countable_copy iterative.{0}
  have hn := (h.models zf).mpr (Full.zf Trees.wf)
  exact ⟨N, he, hn, of_signs (zf_implies_zermelo.models hn)
    (fun _ => (h choiceFunctions rfl).mpr (Full.choice _)) (fun _ => rfl)⟩

theorem change (h : CantorProfile M b) (hm : M.Models zf.theory) (r : Bool) :
    ∃ N : MembershipModel.{u}, N.SameProfile M ∧
      N.Models (regularity r).theory ∧ CantorProfile N b := by
  obtain ⟨N, hn, he, hs⟩ := SwitchInvariant.cantorSequential.model hm r
  refine ⟨N, he, hn, of_signs ((regularity_implies_zermelo r).models hn)
    (fun k => he.axioms.choice.mpr (h.choice.mpr k)) ?_⟩
  exact fun k => h.sequential.mp ((CantorSequential.holds M).mp (hs.mp k))

theorem cases_model (r b : Bool) : ∃ M : MembershipModel.{0}, M.Enumerated ∧
    M.Models (regularity r).theory ∧ CantorProfile M b := by
  obtain ⟨N, _, hn, h⟩ := zf_model b
  obtain ⟨V, _, hv, k⟩ := h.change hn r
  obtain ⟨M, he, e⟩ := countable_copy V
  have hm := (e.models _).mpr hv
  exact ⟨M, he, hm, of_signs ((regularity_implies_zermelo r).models hm)
    (fun a => (e choiceFunctions rfl).mpr (k.choice.mpr a))
    (fun a => k.sequential.mp ((CantorSequential.holds V).mp
      ((e _ CantorSequential.closed).mp a)))⟩

end CantorProfile

end TopologyByExample.Forcing
