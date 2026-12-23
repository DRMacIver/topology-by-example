/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Entry

/-!
# Mixing tree entries without changing the guide

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureIteration CapturePatterns CaptureVertices
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {Ω π α β γ η ξ k l a b n B C D E F X Y U R S T p q r x y z f m t L J c i j A : ZFSet.{u}}

/-- Consistent instructions for the tree component can be combined
into a single tagged name. -/
theorem Table.mix (H : Table P U X) (hn : n ∈ aleph1In M.carrier)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (hnum : ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, R p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ)
    (huniq : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q → ∀ e ∈ entries M.carrier true,
      ∀ e' ∈ entries M.carrier true, R p e → R q e' → e = e') :
    ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, R p e →
      ∀ G, IsGeneric P G → p ∈ G → val G (apply X (ZFSet.pair n ξ)) = val G (apply X e) := by
  let t := apply X (ZFSet.pair n n)
  have ht : Name P t := H.name (mem_entries.mpr ⟨hn, hn⟩)
  have htm := ht.mem
  have hnv := trans aleph1In_mem hn
  have hX := H.mem
  have hP := P.P_mem
  have he := entries_mem (V := M.carrier) true
  let S (q a : ZFSet.{u}) := (∃ p ∈ P.P, ∃ e ∈ entries M.carrier true,
    P.Le q p ∧ R p e ∧ a = apply X e) ∨
    (∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, R p e → P.Incompat q p) ∧ a = t
  have hi : Definable2 M.carrier P.Incompat := (P.delta0_incompat 0 1).toDefinable
  have hS : Definable2 M.carrier S := by
    unfold S
    zfdef [le_def P, hi, hR, apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  obtain ⟨b, hb, hb'⟩ := CaptureIteration.mix (P := P) hS fun q hq ↦ by
    by_cases h : ∃ p ∈ P.P, ∃ e ∈ entries M.carrier true, P.Compat q p ∧ R p e
    · obtain ⟨p, hp, e, he, ⟨r, -, hrq, hrp⟩, hr⟩ := h
      exact ⟨r, hrq, _, H.name he, .inl ⟨p, hp, e, he, hrp, hr, rfl⟩⟩
    exact ⟨q, .refl hq, t, ht, .inr ⟨fun p hp e he hr hc ↦ h ⟨p, hp, e, he, hc, hr⟩, rfl⟩⟩
  obtain ⟨ξ, hξ, hv⟩ := H.global hn hb (by
    intro G hg
    obtain ⟨_, -, _, -, hr, hv⟩ := hb' G hg
    rw [hv]
    rcases hr with ⟨p, hp, e, he, -, hr, rfl⟩ | ⟨-, rfl⟩
    · obtain ⟨η, hη, rfl⟩ := hnum p hp e he hr
      exact H.valid hg hn hη
    exact H.valid hg hn hn)
  refine ⟨_, hξ, ?_⟩
  intro p hp e he hr G hg hpg
  obtain ⟨q, hq, a, -, hs, hh⟩ := hb' G hg
  rw [hv _ hg, hh]
  rcases hs with ⟨p', hp', e', he', hl, hr', rfl⟩ | ⟨h, -⟩
  · rw [huniq p hp p' hp' (hg.compat hpg (hg.upward hq hp' hl)) e he e' he' hr hr']
  exact (h p hp e he hr (hg.compat hq hpg)).elim

/-- Tree rows support mixing in the iteration. -/
theorem Table.mixes {C : Plan M.carrier true} {I : C.Iter f j} (H : Table I.poset U X)
    (he : apply f j = row M.carrier I.poset.P I.poset.le X true) : Plan.Mixes I := by
  intro n hn A hr hnum huniq
  obtain ⟨ξ, hξ, h⟩ := H.mix hn hr hnum huniq
  have hx := mem_entries.mpr ⟨hn, hξ⟩
  refine ⟨ξ, hξ, fun u hu e he' hat ↦ ?_⟩
  rw [Test, Test, he, H.row_iff hu hx he', H.row_iff hu he' hx]
  exact ⟨fun G hg hug ↦ by rw [h u hu e he' hat G hg hug],
    fun G hg hug ↦ by rw [h u hu e he' hat G hg hug]⟩


end TopologyByExample.Forcing.CaptureBranch
