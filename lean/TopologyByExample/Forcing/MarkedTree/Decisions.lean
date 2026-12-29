/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Family

/-!
# Reflection at a correctly guessed injection

A dense requirement decides whether the current condition can include some
label from a given set of ordinals. If the set contains the height, every
member of the directed family still admits such an enlargement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit NoNewReals PartitionTight

namespace Sparse

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K U T : ZFSet.{u}}

local notation "κ₁" => aleph1In V
local notation "δ" => Model.height V K

theorem Family.reflects (h : Family V θ K U) (hT : T ∈ K)
    (hr : ran T ∈ K) (hl : Labels κ₁ T) (ht : Reads δ U (apply T δ)) :
    Reflects K δ (ancestors T δ) := by
  have he : ∃ a, a ∈ K := ⟨_, hT⟩
  have hκ := h.model.aleph1 hT
  have hP := h.carrier
  have ho := h.le
  have hd := h.model.height_mem
  have hdT := pair_apply_mem hl.1 (hl.2.1.symm ▸ hd)
  intro X hX hδX
  let A := fun (p a : ZFSet.{u}) ↦ a ∈ X ∧ ∃ t ∈ ran T, ZFSet.pair a t ∈ T ∧ ∀ z ∈ t, z ∈ p
  let R := fun p ↦ ∃ a ∈ κ₁, A p a
  let D := ZFSet.sep
    (fun p ↦ R p ∨ ∀ q ∈ conds V, ZFSet.pair q p ∈ (order V).le → ¬ R q) (conds V)
  have hD : D ∈ K := sep_mem_model h.model hP (by unfold R A; bdef he)
  have hden : (order V).IsDense D := by
    intro p hp
    by_cases ha : ∃ q ∈ conds V, (order V).Le q p ∧ R q
    · obtain ⟨q, hq, hqp, hr⟩ := ha
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hr⟩, hqp⟩
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun q hq hqp hr ↦ ha ⟨q, hq, hqp, hr⟩⟩, .refl hp⟩
  obtain ⟨p, hp, hpd, -⟩ := h.directed.meets _ hD ZFSet.sep_subset hden _ h.empty
  have ha : R p := by
    rcases (ZFSet.mem_sep.mp hpd).2 with ha | hb
    · exact ha
    have htv := trans (h.model.trans hr) (mem_ran.mpr ⟨_, hdT⟩)
    have hq := h.join ht htv hp
    exact (hb _ hq.mem_left hq ⟨_, hd, hδX, _, mem_ran.mpr ⟨_, hdT⟩, hdT,
      fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩).elim
  have hpk := (h.mem hp).2
  have hs : ZFSet.sep (A p) κ₁ ∈ K := sep_mem_model h.model hκ (by unfold A; bdef he)
  obtain ⟨b, hb, hbp⟩ := ha
  obtain ⟨a, haK, hax⟩ := h.model.pick hs ⟨b, ZFSet.mem_sep.mpr ⟨hb, hbp⟩⟩
  obtain ⟨ha, haX, t, -, hat, hts⟩ := ZFSet.mem_sep.mp hax
  obtain rfl := (apply_eq_of_mem hl.1 hat).symm
  refine ⟨a, mem_ancestors.mpr ⟨ZFSet.mem_inter.mpr ⟨haK, ha⟩, ?_⟩, haX⟩
  intro z hz
  obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp ((hl.2.2 a ha).1.1 hz)
  have hid := h.below (isOrdinal_aleph1In.mem_trans hi ha) hn hp (hts _ hz)
  exact (ht.2 i hid n hn).mpr ⟨_, hp, hts _ hz⟩

end Sparse

end TopologyByExample.Forcing.MarkedTree
