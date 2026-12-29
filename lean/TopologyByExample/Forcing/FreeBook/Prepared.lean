/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Local
public import TopologyByExample.Forcing.FreeBook.Supports
public import TopologyByExample.Forcing.Iteration.CS.Closed
import TopologyByExample.Forcing.FarRelationRows.Alternation

/-!
# Preparing the levels for the finite support iteration

Given a ccc order on a bounded finite support domain, wait for its
comparison relation to appear in the preparatory iteration. Use the next
step to handle all tables available by that stage. The remaining tail is
countably closed over this step and hence the common relation still works
in the final ccc extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel ProperIteration StageReflect

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {H : Set ZFSet.{u}}

/-- A countable support iteration of closed preparation steps with the isomorphism
condition supplies the decision tables and common relations for the book. -/
theorem prepared (hCH : CHIn M.carrier) (hpic : Supplies S fun N Q ↦ IsPicIn N.carrier Q)
    (hc : Supplies S fun N Q ↦ IsCountablyClosedIn N.carrier Q) (hp : Supplies S Prepares)
    (hh : IsGeneric (full S) H) : Prepared (finalModel hh) := by
  have ha : AllPic S := hpic.stage
  have h₁ : aleph1In (finalModel hh).carrier = aleph1In M.carrier :=
    ha.alephNatIn_eq hCH hh 1
  have h₂ : aleph2In (finalModel hh).carrier = aleph2In M.carrier :=
    ha.alephNatIn_eq hCH hh 2
  obtain ⟨D, hD, hlate, hearly⟩ := exists_tables hCH ha hh
  refine ⟨D, hD, hlate, fun α hα P hP hcc K hk ↦ ?_⟩
  rw [h₂] at hα
  obtain ⟨β, hβ, hsub, hle⟩ := stage_of_order hCH ha hh hα hP
  have hb := generic_upTo hh hβ
  have hw : aleph1In (stage hh hβ).carrier = aleph1In M.carrier :=
    iter_aleph1 ha.proper _ hb
  have hα' : α ∈ aleph2In (stage hh hβ).carrier := by
    change α ∈ cardSuccIn _ (aleph1In (stage hh hβ).carrier)
    rw [hw]
    exact cardSuccIn_subset_of_subset (ground_stage hh hβ) aleph1In_mem hα
  have hs := isLimitOrdinal_aleph2In.2.2 _ hβ
  obtain ⟨G, hg, he⟩ := FarRelationRows.exists_split_upTo hh hβ hs
  have ht := hc.closed_tail (ZFSet.mem_insert_of_mem _ hs) hh
  change ∃ R : ForcingPoset (stage hh hs).carrier,
    IsCountablyClosedIn (stage hh hs).carrier R ∧
    ∃ L, ∃ hl : IsGeneric R L, ((stage hh hs).extend _ hl).carrier = (finalModel hh).carrier at ht
  rw [CTM.eq_of_carrier_eq he] at ht
  obtain ⟨U, hu, h⟩ := (hp.stage β hβ _ hb).receives (hc.stage β hβ _ hb) hg ht hα'
    hP hle hcc hk
  refine ⟨U, hu, fun x hx T hr hs ↦ h x (hearly α hα β hβ hsub x hx) T ?_ hs⟩
  rwa [hw, ← h₁]

end TopologyByExample.Forcing.FreeBook
