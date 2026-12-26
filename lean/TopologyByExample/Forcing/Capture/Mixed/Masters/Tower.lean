/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Limit

/-!
# Common product masters along a countable tower

Induct on the chain. At a last member first use the reflected master
for the earlier part. Without a last member use the fusion pool of
conditions ready to continue along the chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open NoNewReals (IsChain union_height_mem)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- The marking order admits common product masters with a prescribed height
bound and protections. -/
theorem Sound.tower (h : Sound P A) (hf : Quiet P) (θ T : ZFSet.{u}) :
    ChainTask P h.mem θ T := by
  induction hρ : ZFSet.rank T using WellFoundedLT.induction generalizing T with
  | ind ρ ih =>
    subst hρ
    intro ht hc γ hγ hh p hp hpt hshort B hb hl hclear
    have he := earlier_of_induction (ha := h.mem) ht hc hγ hh
      fun U hu ↦ ih _ hu U rfl
    by_cases hne : ∃ K, K ∈ T
    swap
    · exact ⟨_, (poset P h.mem).le_refl p hp, hshort, hclear, fun _ hk ↦ (hne ⟨_, hk⟩).elim⟩
    by_cases hno : ∀ K ∈ T, ∃ L ∈ T, K ∈ L
    · obtain ⟨K, hK⟩ := hne
      have hr : p ∈ ready P h.mem T := mem_ready.mpr
        ⟨⟨hp, _, hK, hpt K hK⟩, fun _ h ↦ .inl (hpt _ h)⟩
      exact h.tower_limit hf ht hγ hh he hno hr hb hl hclear
    push Not at hno
    obtain ⟨K, hK, hmax⟩ := hno
    obtain ⟨r, hrk, hrp, hrc, hrm⟩ := he _ hK _ hp (hpt _ hK) _ hb hl hclear
    obtain ⟨q, hqr, hqm, hqs, hqc⟩ := h.high hf (ht.model _ hK) hrp.mem_left hrk
      (hh _ hK) hb hl hrc
    refine ⟨_, hqr.trans hrp, hqs, hqc, fun L hL ↦ ?_⟩
    rcases ht.total _ hL _ hK with hl | rfl | hl
    · exact (hrm _ hL hl (hpt _ hL)).mono hqr
    · exact hqm
    · exact (hmax _ hL hl).elim

/-- The unparameterized tower theorem for the marking order. -/
theorem Sound.chain (h : Sound P A) (hf : Quiet P) (ht : IsChain M.carrier θ T)
    (hc : ∀ K ∈ T, conditions P A ∈ K) (hp : p ∈ conditions P A) (hpt : ∀ K ∈ T, p ∈ K) :
    ∃ q, (poset P h.mem).Le q p ∧ ∀ K ∈ T, Master (poset P h.mem) P K q := by
  by_cases hne : ∃ K, K ∈ T
  swap
  · exact ⟨_, (poset P h.mem).le_refl p hp, fun _ hk ↦ (hne ⟨_, hk⟩).elim⟩
  obtain ⟨K, hK⟩ := hne
  have hδ := union_height_mem ht
  have hh : ∀ L ∈ T, Model.height M.carrier L ⊆ ZFSet.sUnion T ∩ aleph1In M.carrier :=
    fun _ hL _ hx ↦ ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_sUnion.mpr ⟨_, hL, (ZFSet.mem_inter.mp hx).1⟩, (ZFSet.mem_inter.mp hx).2⟩
  have hs := short_of_model h.mem (ht.model _ hK) hp (hpt _ hK) hδ (hh _ hK)
  have hb : (∅ : ZFSet.{u}) ∈ fins M.carrier :=
    mem_fins.mpr ⟨ZFSet.empty_subset _, by simp⟩
  obtain ⟨q, hq, -, -, hh⟩ := h.tower hf θ T ht hc _ hδ hh _ hp hpt hs _ hb
    (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) (clear_empty hp)
  exact ⟨_, hq, hh⟩

end TopologyByExample.Forcing.CaptureMarks
