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
import TopologyByExample.Forcing.FarRelationRows.NoTree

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

/-- Cofinal preparation steps suffice. The embeddings for a level are all
available over a single intermediate stage, after the ccc forcing. -/
theorem prepared_early (hCH : CHIn M.carrier) (ha : AllPic S)
    (hc : Supplies S fun N Q ↦ IsCountablyClosedIn N.carrier Q) (hh : IsGeneric (full S) H)
    (hp : ∀ α ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧
      Prepares (stage hh hβ) ((csIterStageQ M S hβ).eval (generic_upTo hh hβ))) :
    let V := (finalModel hh).carrier
    ∃ D ∈ V,
      (∀ α ∈ aleph2In V, ∀ x ∈ V,
        x ⊆ ZFSet.prod (fsDomain V α) (ZFSet.prod (aleph1In V) (aleph1In V)) →
        ∃ δ ∈ aleph2In V, ∀ β ∈ aleph2In V, δ ∈ β → x ∈ apply D β) ∧
      ∀ α ∈ aleph2In V, ∀ P : ForcingPoset V, P.P = fsDomain V α → HasCCC V P →
        ∀ K, ∀ hk : IsGeneric P K, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier,
          ReceivesEarly (stage hh hβ) ((finalModel hh).extend _ hk).carrier K
            {x | x ∈ apply D α} := by
  have h₂ : aleph2In (finalModel hh).carrier = aleph2In M.carrier :=
    ha.alephNatIn_eq hCH hh 2
  obtain ⟨D, hD, hlate, hearly⟩ := exists_tables hCH ha hh
  refine ⟨D, hD, hlate, fun α hα P hP hcc K hk ↦ ?_⟩
  rw [h₂] at hα
  obtain ⟨γ, hγ, hsub, hle⟩ := stage_of_order hCH ha hh hα hP
  obtain ⟨β, hβ, hγβ, hp⟩ := hp γ hγ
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
  refine ⟨_, hs, ?_⟩
  rw [CTM.eq_of_carrier_eq he]
  exact (hp.receives_early (hc.stage β hβ _ hb) hg ht hα' hP
    (FarRelationRows.stage_mono hh hγ hβ hγβ hle) hcc hk).mono
    (fun _ hx ↦ hearly α hα β hβ (fun _ h ↦ hγβ (hsub h)) _ hx)

/-- A countable support iteration of closed preparation steps with the isomorphism
condition supplies the decision tables and common relations for the book. -/
theorem prepared (hCH : CHIn M.carrier) (hpic : Supplies S fun N Q ↦ IsPicIn N.carrier Q)
    (hc : Supplies S fun N Q ↦ IsCountablyClosedIn N.carrier Q) (hp : Supplies S Prepares)
    (hh : IsGeneric (full S) H) : Prepared (finalModel hh) := by
  obtain ⟨D, hD, hl, he⟩ := prepared_early hCH hpic.stage hc hh
    fun α hα ↦ ⟨α, hα, fun _ h ↦ h, hp.stage α hα _ (generic_upTo hh hα)⟩
  refine ⟨D, hD, hl, fun α hα P hP hcc K hk ↦ ?_⟩
  obtain ⟨β, hβ, R, -, hk', hs, -, U, hu, -, h⟩ := he α hα P hP hcc K hk
  refine ⟨U, hu, fun x hx S hr ht ↦ ?_⟩
  rw [← ccc_aleph1In_eq _ _ hcc hk] at hr
  obtain ⟨-, e, he, he'⟩ := h x hx S hr ht
  exact ⟨_, hs he, he'⟩

end TopologyByExample.Forcing.FreeBook
