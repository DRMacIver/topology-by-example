/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Prepare
public import TopologyByExample.Forcing.FreeBranches.PrepFormula
public import TopologyByExample.Forcing.FreeBranches.Pic
public import TopologyByExample.Forcing.Iteration.Iterand.Choice
public import TopologyByExample.Forcing.FreeBook.Prepared
import TopologyByExample.Forcing.JointProfiles.GroundChoice
import TopologyByExample.Forcing.ProperIteration.Stages

/-!
# The ground model for the finite support iteration

Iterate the simultaneous preparation with countable support. Countable
closure preserves CH. The isomorphism condition preserves the strict
power gap and bounds the stages needed for individual tables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel ProperIteration StageReflect

/-- Iterate an order which considers all ccc orders on early finite support domains. -/
theorem preparation {M : CTM.{u}} (hC : HasDefinableChoice M.carrier) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), Supplies S (fun N Q ↦ IsPicIn N.carrier Q) ∧
      Supplies S (fun N Q ↦ IsCountablyClosedIn N.carrier Q) ∧ Supplies S FreeBook.Prepares := by
  obtain ⟨S, hS⟩ := Iterand.exists_supplies (M := M) aleph2In_mem isOrdinal_aleph2In hC
    (Φ := fun V _ X l ↦ X = (allOrders V).P ∧ l = (allOrders V).le)
    uniform_allOrders fun N ↦ ⟨allOrders N.carrier, rfl, rfl, rfl⟩
  have he : Supplies S (fun N Q ↦ Q = allOrders N.carrier) :=
    hS.mono fun N Q h ↦ ForcingPoset.ext h.2.1 h.2.2 h.1
  refine ⟨S, he.mono ?_, he.mono ?_, he.mono ?_⟩
  · rintro N _ rfl
    exact pic family_mem fun _ hi ↦ (mem_family.mp hi).2.1
  · rintro N _ rfl
    exact closed family_mem
  rintro N _ rfl
  exact prepares N

/-- CH and the strict power gap hold together with the required family of tables. -/
theorem exists_prepared : ∃ N : CTM.{u}, CHIn N.carrier ∧
    (¬ HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier))
      (aleph2In N.carrier)) ∧ FreeBook.Prepared N := by
  obtain ⟨M, hM, hC⟩ := exists_isGround_choice.{u}
  obtain ⟨S, hp, hc, hf⟩ := preparation (M := M) hC
  obtain ⟨G, hg, -⟩ := exists_generic M (full S) (full S).one_mem_P
  have ha : AllPic S := hp.stage
  refine ⟨_, ?_, ha.not_powerset_aleph1_le hM.ch hg (hM.large rfl),
    FreeBook.prepared hM.ch hp hc hf hg⟩
  exact countablyClosed_preserves_chIn M _ (hc.countablyClosed (ZFSet.mem_insert _ _)) hg hM.ch

end TopologyByExample.Forcing.FreeBranches
