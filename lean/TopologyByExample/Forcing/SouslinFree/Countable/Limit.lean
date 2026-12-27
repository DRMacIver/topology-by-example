/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.Track
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Preserving hitting sets at limits of countable support iterations

The master condition extension property passes to limit stages by labelled
fusion. A fixed table from the initial prefix reads the hitting set along
the entire construction.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open PPointLimit PPointLimit.Setup TransitiveModel
open LaverHitting (positive positive_mem name_later reads_later)

variable {M : CTM.{u}} {J κ β E : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ}

/-- The limit step, including the empty iteration. -/
theorem extension_limit (hlim : ∀ γ ∈ β, insert γ γ ∈ β)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ConditionalExtension J M S E hl) :
    ConditionalExtension J M S E hβ := by
  intro θ N k q τ p hθ hr h1 hpow hel hP hL hk hkb hkn hE hq hg ht hn hhit hpn hp
  have hm : Model M.carrier θ N := ⟨hθ, hr, h1, hel⟩
  have hb := csIter_isOrdinal S hβ
  rcases (csIter_isOrdinal S hk).mem_trichotomous hb with hlt | rfl | hgt
  · obtain ⟨w, hw, hwf, hz, hi, hc⟩ := csIter_limit_cofinal_seq hθ hr hm.omega hel
      (csIter_mem_M S hβ) hb hlim hlt hkn
    obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hel.1 omega_mem hpn hel.2.1
    have hz' : stage w 0 = k := hz
    subst k
    let X := positive (P S hk) τ
    have hx : X ∈ M.carrier := positive_mem _ ht
    have H : Plan J S hβ θ N w e τ E X :=
      ⟨hm, hpow, hP, hL, hw, hwf, hi, hc, he, hen, ht, hx,
        fun _ _ h ↦ name_later h hn, fun _ hl h ↦ hE.later hl h,
        fun _ _ h ↦ reads_later h ht hn, ih⟩
    obtain ⟨hK, -, -⟩ := csIter_reflect_stage S hθ hr hβ hpow hel hP hL hk hkb hkn
    have hguard := hhit.guard hm hK rfl (hm.trans hE.index) (hm.trans hE.mem) (H.reads _ hk
      (fun _ h ↦ h))
    obtain ⟨r, Q, F, hrun⟩ := H.run hp hpn hg hguard
    exact ⟨r, hrun.master hp, hrun.guard.hitAt hm hpow hP hL rfl hE.index hE.mem
      (hE.later hβ hkb).full (hE.later hβ hkb).sub hx (H.reads _ hβ hkb)⟩
  · refine ⟨q, ⟨res_self hq, hg, fun v _ _ hv ↦ ?_⟩, hhit⟩
    rwa [res_self hp] at hv
  exact (ZFSet.mem_irrefl β (hkb hgt)).elim

/-- For an iteration of limit length it suffices to prove the successor
step of conditional extension. -/
theorem extension_of_succ (S : CSIterSpec M κ) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hsucc : ∀ γ (hγ : γ ∈ κ),
      ConditionalExtension J M S E (ZFSet.mem_insert_of_mem _ hγ) →
      ConditionalExtension J M S E (ZFSet.mem_insert_of_mem _ (hlim γ hγ))) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), ConditionalExtension J M S E hα := fun hα ↦
  PartitionForcing.stage_induction_of_limit (C := fun _ h ↦ ConditionalExtension J M S E h)
    (fun γ hγ _ ↦ hsucc γ hγ) (fun _ _ hl ih ↦ extension_limit hl fun k hk h ↦ ih k h hk) S _ hα

end TopologyByExample.Forcing.IndexedRows
