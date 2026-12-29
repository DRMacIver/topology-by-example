/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.DomPic
public import TopologyByExample.Forcing.TraceForest.DomGeneric
public import TopologyByExample.Forcing.Iteration.Iterand.Choice
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# Uniformity of the dominating order

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open ProperIteration TreePoset CaptureFormula

namespace Dom

private theorem term_conditions : Term.{u} fun V _ _ ↦ (poset V).P := by
  change Term.{u} fun V _ _ ↦ cntSubsetsIn V (records V)
  unfold records
  uform_auto

private theorem term_order : Term.{u} fun V _ _ ↦ (poset V).le := by
  refine Term.of_mem (fun V _ _ _ ↦ (poset V).le_mem) ?_
  have h : Uniform.{u} fun V _ ρ ↦ ∃ q ∈ (poset V).P, ∃ p ∈ (poset V).P,
      ρ 0 = ZFSet.pair q p ∧ Extends V q p := by
    unfold Extends
    uform_auto [term_conditions]
  exact h.of_iff fun _ _ _ _ ↦ ZFSet.mem_pairSep.symm

private theorem uniform_poset : Uniform.{u} fun V _ ρ ↦
    ρ 0 = (poset V).P ∧ ρ 1 = (poset V).le := by
  uform_auto [term_conditions, term_order]

/-- The iterand adds an eventual bound for all old functions. -/
@[expose] def AddsBound (M : CTM.{u}) (P : ForcingPoset M.carrier) : Prop :=
  ∀ G, ∀ hg : IsGeneric P G,
    ∃ F ∈ (M.extend _ hg).carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) F ∧
      ∀ f ∈ funsIn M.carrier (aleph1In M.carrier) (aleph1In M.carrier),
        Faster (aleph1In M.carrier) F f

/-- The dominating order as a countable support iterand. -/
theorem supplies {M : CTM.{u}} (hC : HasDefinableChoice M.carrier) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), Supplies S (fun N Q ↦ IsPicIn N.carrier Q) ∧
      Supplies S (fun N Q ↦ IsCountablyClosedIn N.carrier Q) ∧ Supplies S AddsBound := by
  obtain ⟨S, hS⟩ := Iterand.exists_supplies (M := M) aleph2In_mem isOrdinal_aleph2In hC
    (Φ := fun V _ X l ↦ X = (poset V).P ∧ l = (poset V).le)
    uniform_poset fun N ↦ ⟨poset N.carrier, rfl, rfl, rfl⟩
  have he : Supplies S (fun N Q ↦ Q = poset N.carrier) :=
    hS.mono fun N Q h ↦ ForcingPoset.ext h.2.1 h.2.2 h.1
  refine ⟨S, he.mono ?_, he.mono ?_, he.mono ?_⟩
  · rintro N _ rfl
    exact pic
  · rintro N _ rfl
    exact closed
  rintro N _ rfl G hg
  exact faster hg

end Dom

end TopologyByExample.Forcing.TraceForest
