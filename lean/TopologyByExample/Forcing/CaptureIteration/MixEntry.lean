/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureIteration.Row

/-!
# Mixing entries at a prescribed guide

An instruction may prescribe an entry on each of several regions of
the prefix order. If intersecting regions give identical entries and
all entries have the same guide, one entry works simultaneously on all
regions, including when there are none.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
variable {m U X n : ZFSet.{u}}

namespace Table

variable {wide : Bool} (L : Table P m U X wide)
include L

/-- A single tag gives the requested entries on each of the specified regions. -/
theorem mix (hn : n ∈ CapturePatterns.letters M.carrier wide)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (hnum : ∀ p ∈ P.P, ∀ e ∈ entries M.carrier wide, R p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ)
    (huniq : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q → ∀ e ∈ entries M.carrier wide,
      ∀ e' ∈ entries M.carrier wide, R p e → R q e' → e = e') :
    ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∀ e ∈ entries M.carrier wide, R p e →
      ∀ G, IsGeneric P G → p ∈ G → val G (apply X (ZFSet.pair n ξ)) = val G (apply X e) := by
  obtain ⟨t, ht, ht'⟩ := L.fan.cone L.top (L.numbering.stem_at n)
  have htn := nice_name L.top ht
  have htm := htn.mem
  have hX := L.mem
  have hP := P.P_mem
  have he := entries_mem (V := M.carrier) wide
  let S (q a : ZFSet.{u}) := (∃ p ∈ P.P, ∃ e ∈ entries M.carrier wide,
    P.Le q p ∧ R p e ∧ a = apply X e) ∨
    (∀ p ∈ P.P, ∀ e ∈ entries M.carrier wide, R p e → P.Incompat q p) ∧ a = t
  have hi : Definable2 M.carrier P.Incompat := (P.delta0_incompat 0 1).toDefinable
  have hS : Definable2 M.carrier S := by
    unfold S
    zfdef [le_def P, hi, hR, apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  obtain ⟨b, hb, hb'⟩ := CaptureIteration.mix (P := P) hS fun q hq ↦ by
    by_cases h : ∃ p ∈ P.P, ∃ e ∈ entries M.carrier wide, P.Compat q p ∧ R p e
    · obtain ⟨p, hp, e, he, ⟨r, -, hrq, hrp⟩, hr⟩ := h
      exact ⟨r, hrq, _, L.name he, .inl ⟨p, hp, e, he, hrp, hr, rfl⟩⟩
    exact ⟨q, .refl hq, t, htn, .inr ⟨fun p hp e he hr hc ↦ h ⟨p, hp, e, he, hc, hr⟩, rfl⟩⟩
  have hgood (G) (hG : IsGeneric P G) :
      val G b ∈ (L.fan.system hG).poset.P ∧ (L.fan.system hG).Stem (val G b) (apply m n) := by
    obtain ⟨q, -, a, -, hr, hv⟩ := hb' G hG
    rw [hv]
    rcases hr with ⟨p, hp, e, he, -, hr, rfl⟩ | ⟨-, rfl⟩
    · obtain ⟨η, hη, rfl⟩ := hnum p hp e he hr
      exact L.tree hG hn hη
    exact (good_iff L.top L.fan (L.numbering.stem_at n) htn).mp ht' G hG
  obtain ⟨c, hc, hgc, hcv⟩ := L.fan.normalize L.top (L.numbering.stem_at n) hb hgood
  obtain ⟨ξ, hξ, hξ'⟩ := L.indexes.2.2 n hn c hc hgc
  refine ⟨ξ, hξ, fun p hp e he hr G hG hpg ↦ ?_⟩
  obtain ⟨q, hq, a, -, hs, hv⟩ := hb' G hG
  rw [hξ', hcv G hG, hv]
  rcases hs with ⟨p', hp', e', he', hl, hr', rfl⟩ | ⟨h, -⟩
  · rw [huniq p hp p' hp' (hG.compat hpg (hG.upward hq hp' hl)) e he e' he' hr hr']
  exact (h p hp e he hr (hG.compat hq hpg)).elim

end Table

end TopologyByExample.Forcing.CaptureIteration
